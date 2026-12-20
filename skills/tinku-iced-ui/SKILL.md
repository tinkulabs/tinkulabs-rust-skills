---
name: tinku-iced-ui
description: Diseña e implementa pantallas, barras, paneles, formularios, estados vacíos/carga y herramientas de IA en aplicaciones de escritorio Tinku Labs con Rust e Iced 0.14 (sistema Tinku Cobalt · Pure Black). Úsala al crear o modificar vistas, temas o componentes en crates/desktop. No la uses para inicializar un workspace desde cero (usa rust-project-structuring) ni para proyectos Web o Mobile.
compatibility: Rust estable e Iced 0.14 con soporte SVG local. Funciona sin red; fuente canónica opcional en https://design.tinkulabs.com/desktop/design-tokens.json.
---

# Implementar interfaz Tinku Desktop en Iced 0.14

1. **Inspecciona el módulo de tema existente** (`crates/desktop/src/theme.rs` o `src/tinku.rs`, `components.rs`, `icons.rs` y `state.rs`). Extiende siempre la estructura de tokens existente; nunca escribas colores HEX ni `color!(...)` dentro de `view.rs` o vistas de pantalla.
2. **Aplica las reglas cromáticas innegociables**:
   - **Dark (`Tinku Pure Black`, predeterminado):** Fondo raíz y lienzo `#000000`; superficies en grises neutros puros (`#0C0C0C` barra, `#101010` panel/tarjeta, `#191919` elevado, `#202020` hover, `#292929` divisor/pressed). Prohibido usar azules oscuros (`#0D1117`, `#111824`, `#161B22`, `#192231`, `#283344`, `#192D59`, `#102936` o `#0B1019` como fondo general).
   - **Acción vs. IA:** Reserva Azul Cobalto `#2455E6` para **una sola** acción principal por grupo. Reserva Cian Glaciar (`#73DCFF` Dark / `#036A89` Light) exclusivamente para funciones de IA.
   - **Navegación activa:** Blanco `#F5F7FA` con texto `#0B1019` en Dark; cobalto suave `#E4ECFF` con texto `#193EBC` en Light (nunca pastillas negras en Light).
   - **Fidelidad documental:** Documentos PDF, imágenes y vídeo sobre `canvas` conservan su color original en ambos temas; sin degradados ni sombras azuladas.
3. **Respeta la ergonomía nativa de escritorio** (distinta de Web y Mobile):
   - Barra superior integrada de `46 px` (`34×34 px` acciones con tooltip; `44×46 px` controles de ventana en Windows).
   - Controles compactos (`34 px` cómodo / `28 px` compacto), múltiplos de `4 px` (`4, 8, 12, 16, 24, 32`), radios `6 / 8 / 12 / 16 px` y cifras tabulares en contadores, páginas, tiempos o progreso.
   - Mantén tareas pesadas en `Task::perform` / Tokio fuera del hilo UI, con progreso cancelable y soporte offline (modo invitado funcional).
4. **Coordina teclado y contraste**: Integra nuevos controles interactivos en el recorrido `Tab` / `Shift+Tab` / `Enter` / `Esc` y conserva el test unitario de contraste WCAG AA (`relative_contrast >= 4.5` en texto y `>= 3.0` en foco/iconos).
5. **Valida antes de entregar**: Ejecuta `cargo fmt --all -- --check`, `cargo test --workspace` y `cargo clippy --workspace --all-targets -- -D warnings`.

## Referencias bajo demanda (cargar solo si hacen falta valores o snippets)

- [Tokens y matriz de estados](references/tokens-and-states.md): Los 34 tokens Light/Dark, colores prohibidos y estados `Active / Hovered / Pressed / Selected / Disabled / Focused`.
- [Patrones Iced 0.14](references/iced-patterns.md): Estilos listos para botones, pestañas, paneles IA, SVG `LazyLock`, estados vacíos/progreso y test de contraste.
