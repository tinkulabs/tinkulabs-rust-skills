# Validación

Ejecuta desde la raíz del producto. Si falta `Cargo.lock`, créalo primero con `cargo generate-lockfile`:

```text
cargo metadata --no-deps --format-version 1 --locked
cargo fmt --all -- --check
cargo check --workspace --locked
cargo test --workspace --locked
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo build --release --locked
```

Comprueba que hay un binario Iced, que `desktop` depende de `engine` y `platform` y que los dos crates de biblioteca no dependen de la interfaz ni entre sí. `cargo tree -p <repositorio>-engine` muestra su árbol. Después de descargar las dependencias puedes repetir con `--offline` para comprobar que el entorno de desarrollo no intenta acceder al registro en esa ejecución.

La prueba de mantenimiento `scripts/smoke-test.ps1`, relativa a la skill, usa una raíz temporal única y crea allí `tinku-demo`. Verifica archivos previos, ausencia de carpeta anidada, hash tras repetir y conflictos antes de escribir. Con `-ValidateRust` ejecuta la suite anterior y comprueba los miembros. No incluyas el demo, `target/`, preferencias ni logs en el repositorio.

## Prueba gráfica

1. Ejecuta `cargo run --locked` en un entorno con pantalla, usando una cuenta de prueba sin preferencias previas de Tinku Demo. Comprueba el tema oscuro predeterminado, el espacio de trabajo, la versión y la barra compacta de borde a borde. En Windows prueba que solo haya una barra de título, arrastra desde el espacio libre, redimensiona por los bordes y esquinas, maximiza y restaura con doble clic, abre el menú del sistema con clic derecho y usa los botones de minimizar, maximizar/restaurar y cerrar.
2. Abre Cuenta y comprueba `Invitado`, `Plan Free`, `Sesión: sin iniciar` y ausencia de una cuenta vinculada. Alterna a claro con un clic; el panel debe seguir abierto. Tras el guardado, cierra y reabre: el tema debe mantenerse.
3. Abre Configuración y vuelve a oscuro con `Tab`/`Shift+Tab` y `Enter` o espacio. Valida el anillo de foco, `Esc`, hover y pressed. Comprueba ventana mínima y escalado del SO, idealmente al 125 % o al 150 %.
4. En el perfil de prueba, introduce TOML inválido; confirma predeterminado y aviso, y verifica que al cambiar el tema aparece el respaldo. Prueba sin conectividad para verificar que el binario y la cuenta invitada funcionan sin servicios.

Informa separadamente de pruebas automatizadas, comprobaciones de interfaz realizadas y comprobaciones no ejecutadas por falta de escritorio, toolchain, conectividad o permisos.
