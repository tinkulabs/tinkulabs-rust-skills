# Sistema de diseño en Iced (Tinku Cobalt · Pure Black)

Fuente canónica de tokens: `https://design.tinkulabs.com/desktop/design-tokens.json` y `AI-GUIDELINES.md`.
Centraliza colores, tipografía, espaciado y radios en `theme.rs`; reutiliza `components.rs` y SVG locales (`assets/branding/mark.svg` es el oso oficial de Tinku Labs). Prohibido escribir HEX fuera de `theme.rs` o usar fondos oscuros azulados (`#0D1117`, `#111824`, `#161B22`, `#192231`, `#283344`, `#192D59`, `#102936`, `#0B1019` como fondo general).

| Token semántico | Dark (`Tinku Pure Black`, default) | Light |
| --- | --- | --- |
| `background` / `canvas` | `#000000` | `#F7F8FA` |
| `toolbar` | `#0C0C0C` | `#FFFFFF` |
| `surface` / `sidebar` | `#101010` | `#FFFFFF` |
| `elevated` (`raised`) | `#191919` | `#EEF1F6` |
| `hover` (`surface-hover`) | `#202020` | `#EEF1F6` |
| `pressed` / `border` (`line`) | `#292929` | `#E4E8EF` / `#DCE2EB` |
| `text` (`ink`) | `#F5F7FA` | `#0B1019` |
| `secondary` (`muted`) | `#A1A1AA` | `#526176` |
| `icon` | `#E4E4E7` | `#526176` |
| `disabled` | `#636363` | `#8A94A3` |
| `primary` / `hover` / `pressed` | `#2455E6` / `#3565ED` / `#193EBC` | `#2455E6` / `#3565ED` / `#193EBC` |
| `nav_active` / `nav_active_ink` | `#F5F7FA` / `#0B1019` | `#E4ECFF` / `#193EBC` |
| `ai` / `ai_surface` / `ai_border` | `#73DCFF` / `#101010` / `#303030` | `#036A89` / `#E4F7FF` / `#B8E6F5` |
| `focus` | `#89ABFF` | `#2455E6` |
| `success` / `warning` / `error` | `#34D399` / `#FBBF24` / `#FF626F` | `#05744E` / `#895300` / `#B5223B` |

Contraste mínimo: **4,5:1** en texto y **3:1** en foco/iconos (`foregrounds_and_focus_meet_contrast_targets`). Conserva siempre el color original de documentos PDF y medios en ambos temas, sin degradados ni sombras azuladas.

## Barra superior integrada (`46 px`) y foco por teclado

- **Geometría:** Fila de `46` unidades lógicas de borde a borde sobre `toolbar`, separada por `1 px` (`border`). Izquierda: oso (`24 px`, blanco en Dark y Cobalto `#2455E6` en Light) + nombre del producto en negrita + zona libre de arrastre. Centro opcional: pestañas o búsqueda. Derecha: Sol/Luna, Configuración y Cuenta (`34×34 px` con tooltip).
- **Windows:** Sin barra nativa; integra Minimizar, Maximizar/Restaurar y Cerrar (`44×46 px`) al extremo derecho, doble clic para maximizar/restaurar, clic derecho para menú del sistema y bordes de redimensionado (`5 px`). En macOS/Linux conserva los controles del SO.
- **Teclado:** `Tab` / `Shift+Tab` recorren el foco explícito (Iced 0.14 no expone foco nativo en botones estándar), `Enter`/`Espacio` activa y `Esc` cierra paneles o avisos. Alternar tema guarda en segundo plano sin reiniciar el estado de trabajo.
