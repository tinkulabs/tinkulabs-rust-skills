#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Get-ExistingItem([string] $Path) {
    try {
        Get-Item -LiteralPath $Path -Force -ErrorAction Stop
    } catch [System.Management.Automation.ItemNotFoundException] {
        return $null
    }
}

function Assert-SafePath([string] $RelativePath, [bool] $Directory) {
    $parts = $RelativePath -split '/'
    $path = $root.FullName
    for ($i = 0; $i -lt $parts.Length; $i++) {
        $path = Join-Path $path $parts[$i]
        $item = Get-ExistingItem $path
        if ($null -eq $item) { return }
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw "Refusing to follow a link or junction: $path"
        }
        $expectsDirectory = $Directory -or ($i -lt ($parts.Length - 1))
        if ($item.PSIsContainer -ne $expectsDirectory) {
            throw "File/directory conflict: $path"
        }
    }
    $item
}

function Write-NewFile([string] $Path, [string] $Content) {
    $parent = Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    $temporary = Join-Path $parent ('.tinku-' + [Guid]::NewGuid().ToString('N') + '.tmp')
    $bytes = $utf8.GetBytes($Content)
    $stream = [IO.File]::Open($temporary, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
    try {
        try {
            $stream.Write($bytes, 0, $bytes.Length)
        } finally {
            $stream.Dispose()
        }
        # Same directory; Move refuses an existing destination.
        [IO.File]::Move($temporary, $Path)
    } finally {
        if ([IO.File]::Exists($temporary)) { [IO.File]::Delete($temporary) }
    }
}

function Find-NestedManifest([string] $Directory) {
    foreach ($child in (Get-ChildItem -LiteralPath $Directory -Directory -Force)) {
        if ($child.Name.StartsWith('.') -or $child.Name -in @('target', 'node_modules') -or
            ($child.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
        $manifestPath = Join-Path $child.FullName 'Cargo.toml'
        if (Test-Path -LiteralPath $manifestPath -PathType Leaf) { return $manifestPath }
        $nested = Find-NestedManifest $child.FullName
        if ($nested) { return $nested }
    }
}

if ((Get-Location).Provider.Name -ne 'FileSystem') {
    throw 'Run the initializer from the product directory in a filesystem shell.'
}
$root = Get-Item -LiteralPath (Get-Location).ProviderPath -Force
if ($root.Attributes -band [IO.FileAttributes]::ReparsePoint) {
    throw 'Open the real product directory, rather than a link or junction.'
}
$repository = $root.Name
if ($repository.Length -gt 50 -or $repository -cnotmatch '\Atinku-([a-z][a-z0-9]*(?:-[a-z][a-z0-9]*)*)\z') {
    throw 'Expected tinku-<product>, at most 50 ASCII characters, with lowercase alphanumeric segments starting with a letter.'
}
$slug = $Matches[1]
$acronyms = @('ai', 'api', 'cli', 'gui', 'mcp', 'pdf', 'ui')
$words = foreach ($segment in ($slug -split '-')) {
    if ($segment -in $acronyms) { $segment.ToUpperInvariant() }
    else { $segment.Substring(0, 1).ToUpperInvariant() + $segment.Substring(1) }
}
$configParts = foreach ($segment in ($slug -split '-')) {
    $segment.Substring(0, 1).ToUpperInvariant() + $segment.Substring(1)
}
$identity = [ordered]@{
    REPOSITORY = $repository
    PRODUCT = 'Tinku ' + ($words -join ' ')
    APP_ID = "com.tinkulabs.$slug"
    CONFIG_NAME = 'Tinku' + ($configParts -join '-')
}
Write-Host ('Project: {0} | {1} | {2}' -f $identity.PRODUCT, $identity.APP_ID, $identity.CONFIG_NAME)
$manifest = Assert-SafePath 'Cargo.toml' $false
$marker = "# tinkulabs: rust-project-structuring / $repository"
$utf8 = [Text.UTF8Encoding]::new($false, $true)
if ($manifest) {
    $reader = [IO.StreamReader]::new($manifest.FullName, $utf8)
    try {
        $firstLine = $reader.ReadLine()
    } finally {
        $reader.Dispose()
    }
    if ($firstLine -cne $marker) {
        throw 'Existing Rust manifest or different product identity. Review it and integrate manually; no files were written.'
    }
} else {
    foreach ($path in @('Cargo.lock', 'src/main.rs', 'src/lib.rs')) {
        if (Assert-SafePath $path $false) {
            throw "Existing Rust layout at $path. Review it and integrate manually; no files were written."
        }
    }
    $nested = Find-NestedManifest $root.FullName
    if ($nested) {
        throw "Existing Rust manifest at $nested. Review it and integrate manually; no files were written."
    }
    for ($parent = $root.Parent; $parent; $parent = $parent.Parent) {
        if (Test-Path -LiteralPath (Join-Path $parent.FullName 'Cargo.toml') -PathType Leaf) {
            throw "Ancestor Rust manifest at $($parent.FullName). Review workspace boundaries; no files were written."
        }
    }
}

$templates = Get-Item -LiteralPath (Join-Path $PSScriptRoot '../assets/templates')
$prefixLength = $templates.FullName.Length + 1
$plan = foreach ($template in (Get-ChildItem -LiteralPath $templates.FullName -Filter '*.tmpl' -File -Force -Recurse)) {
    $relativePath = $template.FullName.Substring($prefixLength).Replace('\', '/') -replace '\.tmpl$', ''
    $existing = Assert-SafePath $relativePath $false
    if (-not $manifest -and $existing -and $relativePath.StartsWith('crates/')) {
        throw "Existing Rust file at $relativePath. Review it and integrate manually; no files were written."
    }
    $content = [IO.File]::ReadAllText($template.FullName, $utf8)
    foreach ($key in $identity.Keys) {
        $content = $content.Replace("@@$key@@", $identity[$key])
    }
    if ($content -cmatch '@@[A-Z_]+@@') { throw "Unknown token: $relativePath" }
    [pscustomobject]@{ RelativePath = $relativePath; Existing = $existing; Content = $content }
}
if ($marker -cne (($plan | Where-Object RelativePath -CEQ 'Cargo.toml').Content -split '\r?\n')[0]) {
    throw 'The workspace template is missing or has an invalid identity marker.'
}

$created = 0
$preserved = 0
# Publish the manifest first so a partially completed generation can be retried.
foreach ($file in ($plan | Sort-Object @{ Expression = { $_.RelativePath -ne 'Cargo.toml' } }, RelativePath)) {
    if ($file.Existing) {
        $preserved++
        if ([IO.File]::ReadAllText($file.Existing.FullName, [Text.Encoding]::UTF8) -cne $file.Content) {
            Write-Host "Preserved existing: $($file.RelativePath)"
        }
    } elseif ($PSCmdlet.ShouldProcess($file.RelativePath, 'Create from template')) {
        Assert-SafePath $file.RelativePath $false | Out-Null
        Write-NewFile (Join-Path $root.FullName $file.RelativePath) $file.Content
        $created++
    }
}
Write-Host "Created: $created; preserved: $preserved. Cargo.lock is managed by Cargo."
