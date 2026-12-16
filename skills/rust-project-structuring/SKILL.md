---
name: rust-project-structuring
description: Inicializa o completa la base arquitectónica de una aplicación de escritorio nativa de Tinku Labs en Rust, Iced y Cargo Workspace. Úsala cuando se pida arrancar, estructurar o adaptar un proyecto tinku-* en la carpeta actual. No la uses para implementar funcionalidades de producto, autenticación, licencias, actualizaciones o empaquetado.
compatibility: PowerShell 5.1 en Windows o PowerShell 7 en macOS/Linux para el generador; Rust estable con cargo, rustfmt y Clippy para validar. La primera compilación puede requerir acceso al registro de crates; la aplicación funciona localmente.
---

# Inicializar la base de escritorio

1. Confirma la ruta de trabajo y el nombre **de la carpeta actual**. Inspecciona archivos visibles y ocultos, `git status --short` si hay Git y las instrucciones aplicables (`AGENTS.md`, `AGENTS.override.md` y reglas del agente). No crees otra carpeta de producto. Si el nombre no cumple la convención, identifica el directorio correcto o informa del bloqueo; no renombres carpetas existentes.
2. Identifica los manifiestos Cargo, fuentes Rust, toolchain y CI existentes. Lee [estructura e identidad](references/project-structure.md) para decidir si es una instalación nueva, una repetición o una adaptación. Conserva configuraciones y código; para Rust previo sin marcador, usa `cargo metadata --no-deps --format-version 1` si es viable y revisa los manifiestos antes de proponer o integrar cambios aditivos. Pide autorización solo para sustituir, mover o eliminar trabajo existente. No ejecutes la plantilla a ciegas sobre un workspace desconocido.
3. Resuelve el directorio de la skill que entregó el agente. Desde la raíz **del producto**, ejecuta `& '<ruta absoluta de la skill>/scripts/init.ps1'` en PowerShell. Puedes añadir `-WhatIf` para previsualizar. Los archivos en `assets/templates` se materializan en esa raíz sin el sufijo `.tmpl`; el script preserva todo archivo previo. Si no hay PowerShell, aplica el mismo contrato y las mismas plantillas manualmente: preflight de conflictos, orden de escritura, sustitución de tokens y creación exclusiva. En adaptaciones, incorpora las convenciones de agente como sección aditiva si faltan y son compatibles con las reglas existentes; no dupliques secciones ni reemplaces reglas.
4. Revisa el árbol y los diffs. Comprueba la identidad, los miembros de Cargo, que los archivos preservados sigan gobernando la integración y que la aplicación siga siendo una base local y genérica. Verifica la [barra superior compacta](references/ui-guidelines.md); en una adaptación, aplica el diseño mediante un diff revisado que preserve las herramientas existentes. Si no existe `Cargo.lock`, ejecuta `cargo generate-lockfile`. Ante un lockfile existente, valida con `--locked`; si necesita cambiar, revisa el impacto antes de modificarlo con Cargo.
5. Ejecuta [las validaciones](references/validation.md). Usa `tinku-demo` fuera del repositorio de skills al probar el generador. Si hay escritorio disponible, abre la aplicación y valida cambio de tema, reinicio y cuenta invitada. Informa de los resultados reales, la identidad, los archivos preservados, cualquier conflicto y el primer comando para ejecutar la aplicación.

## Referencias bajo demanda

- [Arquitectura y extensiones](references/architecture.md): límites de crates, cuenta, plan y futuras skills.
- [Estructura e identidad](references/project-structure.md): reglas de generación, colisiones e identificadores.
- [Código y dependencias](references/coding-standards.md): versiones de referencia, licencias y prácticas Rust.
- [Diseño Iced](references/ui-guidelines.md): barra integrada, tokens, controles y navegación.
- [Configuración](references/configuration.md): preferencias, rutas y migraciones.
- [Seguridad](references/security.md): datos locales, credenciales y publicación futura.
- [Validación](references/validation.md): comandos, prueba de humo y criterios observables.
