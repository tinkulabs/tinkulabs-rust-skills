# Tinku Labs Rust Skills

Estándares reutilizables para desarrollar aplicaciones de escritorio nativas de Tinku Labs. Cada skill es un paquete [Agent Skills](https://agentskills.io/specification) independiente que incluye las instrucciones y recursos necesarios.

## Catálogo

| Skill | Cuándo usarla |
| --- | --- |
| [`rust-project-structuring`](skills/rust-project-structuring/SKILL.md) | Al iniciar o adaptar la base Rust + Iced de un producto `tinku-*`: workspace (`desktop` / `engine` / `platform`), barra integrada de `46 px`, configuración local y `AGENTS.md`. |
| [`tinku-iced-ui`](skills/tinku-iced-ui/SKILL.md) | Al diseñar o implementar pantallas, barras, paneles, estados e IA en `crates/desktop` siguiendo el sistema de diseño **Tinku Cobalt · Pure Black** (`design.tinkulabs.com/desktop`). |

## Instalar una skill

Clona el repositorio de skills fuera del producto. Desde la raíz del clon, copia **el directorio completo** de la skill (incluye `assets`, `references` y `scripts`). El siguiente ejemplo usa PowerShell y una ubicación de usuario compatible con ambos agentes:

```powershell
git clone https://github.com/tinkulabs/tinkulabs-rust-skills.git
Set-Location tinkulabs-rust-skills
$skills = Join-Path $HOME '.agents/skills'
$target = Join-Path $skills 'rust-project-structuring'
if (Test-Path -LiteralPath $target) { throw "Ya existe una copia en $target; revisa el diff antes de actualizarla." }
New-Item -ItemType Directory -Force -Path $skills | Out-Null
Copy-Item -LiteralPath 'skills/rust-project-structuring' -Destination $target -Recurse
```

- **Codex CLI/IDE**: la ruta de usuario es `~/.agents/skills/`; para instalar solo en un proyecto, copia a `<proyecto>/.agents/skills/`. Usa `/skills` para elegirla o menciona `$rust-project-structuring` en el prompt. Consulta la [documentación oficial de Codex](https://developers.openai.com/codex/build-skills#where-codex-loads-local-skills).
- **OpenCode V2**: detecta la ruta de usuario del ejemplo y `<proyecto>/.agents/skills/`. Sus rutas nativas equivalentes son `~/.config/opencode/skills/` y `<proyecto>/.opencode/skills/`. Menciona `@rust-project-structuring`. Consulta la [documentación oficial de OpenCode](https://opencode.ai/docs/skills/#discovery).

Usa una sola ubicación por agente para evitar definiciones duplicadas.

## Crear un proyecto

1. Ten disponible Rust estable con Cargo, Clippy y rustfmt. Para la instalación habitual en Windows usa Rustup y el toolchain MSVC con **Desktop development with C++** y Windows SDK, según la [guía de Rust](https://www.rust-lang.org/tools/install). El generador usa Windows PowerShell 5.1 o PowerShell 7.
2. Crea la carpeta del producto, por ejemplo `tinku-editor`, y abre el agente **dentro** de ella. La skill trabaja en la carpeta actual.
3. Solicita la inicialización. Ejemplos:
   - Codex: «`$rust-project-structuring` Inicializa esta carpeta como aplicación de escritorio Tinku Labs y valida el workspace».
   - OpenCode: «`@rust-project-structuring` Inicializa la base nativa en la carpeta actual y conserva el `AGENTS.md` existente».
4. Revisa el resumen del agente y arranca la base con `cargo run --locked`.

También puedes invocar el generador sin agente desde la raíz del producto:

```powershell
$init = Join-Path $HOME '.agents/skills/rust-project-structuring/scripts/init.ps1'
& $init -WhatIf
& $init
# Ejecuta el siguiente comando solo si todavía no existe Cargo.lock.
cargo generate-lockfile
cargo run --locked
```

Si la política local impide ejecutar scripts en Windows, verifica `Get-ExecutionPolicy -List`. Cuando esté autorizado por tu entorno, una invocación con `powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $init` aplica esa política solo al proceso; las directivas de grupo tienen prioridad. La compilación inicial descarga dependencias. El binario funciona en modo invitado, sin Internet ni un backend.

## Convenciones y nuevas skills

Mantén cada skill bajo `skills/<nombre-kebab-case>/`, con nombre y descripción de activación en `SKILL.md`. Usa referencias progresivas y añade scripts solo cuando hagan el flujo más reproducible. Los proyectos generados usan Rust e Iced nativos, capas explícitas y recursos locales. Consulta [CONTRIBUTING.md](CONTRIBUTING.md) para añadir o probar una skill.

**Licencia:** pendiente de decisión de Tinku Labs.
