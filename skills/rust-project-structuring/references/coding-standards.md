# Código y dependencias

- Nombres de código en inglés; mensajes del producto en español. Mantén el texto visible en la capa de presentación y evita que el dominio devuelva texto traducido. Con un segundo idioma, mueve esos textos a un catálogo con fallback y etiquetas de idioma.
- Modela errores recuperables con `Result` y tipos `thiserror` en la capa propietaria. Presenta acciones comprensibles para el usuario y registra metadatos técnicos por separado. Evita `unwrap`, `expect`, `unsafe`, clones innecesarios y abstracciones especulativas.
- Las vistas no hacen E/S. Usa tareas Iced y Tokio; despacha E/S bloqueante con `spawn_blocking`. Para procesamiento sostenido, diseña límites de concurrencia, progreso y cancelación antes de incorporarlo.
- Añade dependencias solo cuando exista una responsabilidad. Revisa features y dependencias transitivas, documenta decisiones y conserva el lockfile de la aplicación. Centraliza versiones de los crates en el workspace.

## Base consultada

[Rust estable 1.100.1](https://doc.rust-lang.org/stable/releases.html), [edición 2024 y resolver 3](https://doc.rust-lang.org/cargo/reference/resolver.html) e [Iced 0.14.0](https://docs.rs/iced/0.14.0/iced/). `rust-toolchain.toml` selecciona `stable`; `rust-version = "1.100"` declara el mínimo objetivo del workspace. El renderizador Tiny Skia evita la dependencia del backend de GPU en la base y admite SVG; Tokio ejecuta las tareas de Iced.

Versiones base del manifiesto, contrastadas con el registro de crates: [Tokio 1.54.2](https://crates.io/crates/tokio/1.54.2), [Serde 1.0.230](https://crates.io/crates/serde/1.0.230), [TOML 1.2.3](https://docs.rs/toml/latest/toml/), [directories 6.0.0](https://docs.rs/directories/6.0.0/directories/), [tracing 0.1.45](https://crates.io/crates/tracing/0.1.45), [tracing-subscriber 0.3.24](https://crates.io/crates/tracing-subscriber/0.3.24), [thiserror 2.0.21](https://crates.io/crates/thiserror/2.0.21) y [tempfile 3.27.0](https://crates.io/crates/tempfile/3.27.0). Las restricciones compatibles se resuelven con Cargo; registra la versión real con `cargo tree` y `cargo --version`. Antes de renovar la plantilla, comprueba las API, MSRV y licencias, y regenera el demo de validación.
