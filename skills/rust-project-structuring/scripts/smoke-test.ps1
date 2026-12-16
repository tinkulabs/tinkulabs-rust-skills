#Requires -Version 5.1
[CmdletBinding()]
param([switch] $ValidateRust)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Get-Snapshot {
    Get-ChildItem -File -Force -Recurse | Sort-Object FullName | ForEach-Object {
        '{0}: {1}' -f $_.FullName, (Get-FileHash -LiteralPath $_.FullName).Hash
    }
}

function Assert-Rejected([string] $ExpectedMessage) {
    $before = Get-Snapshot
    try {
        & $initializer
        throw 'The initializer unexpectedly succeeded.'
    } catch {
        if ($_.Exception.Message -notlike "$ExpectedMessage*") { throw }
    }
    if (Compare-Object $before (Get-Snapshot)) { throw 'Preflight changed existing files.' }
}

function Invoke-Cargo {
    Write-Host "cargo $args"
    cargo @args
    if ($LASTEXITCODE -ne 0) { throw "Cargo failed: $args (exit $LASTEXITCODE)" }
}

$scratch = Join-Path ([IO.Path]::GetTempPath()) ('tinku skill ' + [Guid]::NewGuid().ToString('N'))
$initializer = Join-Path $PSScriptRoot 'init.ps1'
[IO.Directory]::CreateDirectory($scratch) | Out-Null
try {
    $demo = Join-Path $scratch 'tinku-demo'
    [IO.Directory]::CreateDirectory($demo) | Out-Null
    Push-Location $demo
    try {
        Set-Content -LiteralPath 'AGENTS.md' -Value 'Existing instructions.'
        Set-Content -LiteralPath 'README.md' -Value 'Existing documentation.'
        Set-Content -LiteralPath 'keep.txt' -Value 'Existing data.'
        [IO.Directory]::CreateDirectory((Join-Path $demo 'crates/desktop')) | Out-Null
        $originals = Get-Snapshot
        & $initializer -WhatIf
        if (Compare-Object $originals (Get-Snapshot)) { throw 'WhatIf modified the project.' }
        & $initializer
        if (Test-Path -LiteralPath 'tinku-demo') { throw 'Nested project directory.' }
        if (Compare-Object $originals (Get-Snapshot) | Where-Object SideIndicator -EQ '<=') {
            throw 'Generation removed or overwrote an existing file.'
        }
        if (-not (Test-Path -LiteralPath '.github/workflows/ci.yml')) { throw 'CI was not generated.' }
        if (-not (Test-Path -LiteralPath '.gitignore')) { throw 'Git ignore was not generated.' }
        if (-not (Select-String -LiteralPath 'crates/desktop/Cargo.toml' -Pattern '^application-id = "com\.tinkulabs\.demo"$')) {
            throw 'Product identity was not rendered.'
        }
        if ($ValidateRust) { Invoke-Cargo generate-lockfile }
        elseif (Test-Path -LiteralPath 'Cargo.lock') { throw 'The initializer wrote a Cargo.lock.' }
        Add-Content -LiteralPath 'crates/engine/src/lib.rs' -Value '// User edit.'
        $first = Get-Snapshot
        & $initializer
        if (Compare-Object $first (Get-Snapshot)) { throw 'Second run changed the project.' }

        if ($ValidateRust) {
            $metadata = (Invoke-Cargo metadata --locked --no-deps --format-version 1) | ConvertFrom-Json
            if (Compare-Object @('tinku-demo', 'tinku-demo-engine', 'tinku-demo-platform') @($metadata.packages.name)) {
                throw 'Unexpected workspace packages.'
            }
            $desktop = $metadata.packages | Where-Object name -EQ 'tinku-demo'
            $projectEdges = @($desktop.dependencies | Where-Object source -EQ $null | ForEach-Object name)
            if (Compare-Object @('tinku-demo-engine', 'tinku-demo-platform') $projectEdges) {
                throw 'Unexpected desktop dependencies.'
            }
            $libraryEdges = @($metadata.packages | Where-Object name -NE 'tinku-demo' |
                ForEach-Object dependencies | Where-Object { $_.name -eq 'iced' -or $null -eq $_.source })
            if ($libraryEdges.Count -ne 0) { throw 'Crate boundaries were violated.' }
            Invoke-Cargo fmt --all '--' --check
            Invoke-Cargo check --workspace --locked
            Invoke-Cargo test --workspace --locked
            Invoke-Cargo clippy --workspace --all-targets --locked '--' -D warnings
            Invoke-Cargo build --release --locked
        }
    } finally {
        Pop-Location
    }

    foreach ($case in @('tinku-conflict', 'tinku-existing', 'tinku-nested')) {
        $directory = Join-Path $scratch $case
        [IO.Directory]::CreateDirectory($directory) | Out-Null
        Push-Location $directory
        try {
            if ($case -eq 'tinku-conflict') {
                Set-Content -LiteralPath 'docs' -Value 'This file prevents a docs directory.'
                Assert-Rejected 'File/directory conflict:'
            } elseif ($case -eq 'tinku-existing') {
                Set-Content -LiteralPath 'Cargo.toml' -Value '[workspace]'
                Assert-Rejected 'Existing Rust manifest'
            } else {
                [IO.Directory]::CreateDirectory((Join-Path $directory 'plugins/sample')) | Out-Null
                Set-Content -LiteralPath 'plugins/sample/Cargo.toml' -Value '[workspace]'
                Assert-Rejected 'Existing Rust manifest'
            }
        } finally {
            Pop-Location
        }
    }
    Write-Host 'Scaffold smoke test passed.'
} finally {
    Remove-Item -LiteralPath $scratch -Recurse -Force
}
