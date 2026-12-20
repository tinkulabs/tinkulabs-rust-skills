# Tokens Semánticos y Estados (Tinku Cobalt · Pure Black)

Fuente JSON completa: `https://design.tinkulabs.com/desktop/design-tokens.json` (o módulo Rust directo en `https://design.tinkulabs.com/desktop/tinku.rs`).

## 1. Los 34 tokens semánticos definitivos

### Superficies y estructura
| Token | Light | Dark | Rol en Iced |
| --- | --- | --- | --- |
| `background` | `#F7F8FA` | `#000000` | Fondo raíz de la ventana |
| `canvas` | `#F7F8FA` | `#000000` | Escenario central detrás de páginas PDF, imágenes o vídeo |
| `toolbar` | `#FFFFFF` | `#0C0C0C` | Barra de título (`46 px`) y barras de herramientas |
| `surface` | `#FFFFFF` | `#101010` | Tarjetas, paneles, botones secundarios e inputs |
| `sidebar` | `#FFFFFF` | `#101010` | Navegación lateral e inspectores de propiedades |
| `raised` | `#EEF1F6` | `#191919` | Contenedores elevados, tooltips y fondos desactivados |
| `surface_hover` | `#EEF1F6` | `#202020` | Hover de controles secundarios y filas |
| `surface_pressed` | `#E4E8EF` | `#292929` | Pressed de controles secundarios |
| `line` | `#DCE2EB` | `#292929` | Divisores (`1 px`) y bordes por defecto |
| `line_strong` | `#C5CDD8` | `#525252` | Borde enfatizado y borde en hover |

### Texto, iconos e interacción
| Token | Light | Dark | Rol en Iced |
| --- | --- | --- | --- |
| `ink` | `#0B1019` | `#F5F7FA` | Texto principal |
| `muted` | `#526176` | `#A1A1AA` | Texto secundario y metadatos |
| `icon` | `#526176` | `#E4E4E7` | Tinte de iconos SVG Tabler (trazo `1,75`) |
| `accent` | `#193EBC` | `#89ABFF` | Enlaces e indicadores puntuales |
| `selected` | `#E4ECFF` | `#242424` | Fondo de herramienta conmutable activa o fila seleccionada |
| `selected_ink` | `#193EBC` | `#89ABFF` | Texto e icono sobre `selected` |
| `focus` | `#2455E6` | `#89ABFF` | Anillo/borde de foco por teclado (`2 px`) |
| `track` | `#65758A` | `#858585` | Riel inactivo de switches, sliders y zonas drop punteadas |
| `disabled` | `#8A94A3` | `#636363` | Texto e icono desactivados |

### Navegación, acciones principales, IA y estados
| Token | Light | Dark | Rol en Iced |
| --- | --- | --- | --- |
| `nav_active` | `#E4ECFF` | `#F5F7FA` | Fondo de pestaña de navegación principal activa |
| `nav_active_ink` | `#193EBC` | `#0B1019` | Texto e icono sobre `nav_active` |
| `nav_hover` | `#EEF1F6` | `#191919` | Hover de pestaña inactiva |
| `nav_ink` | `#526176` | `#E4E4E7` | Texto e icono de pestaña inactiva |
| `primary` | `#2455E6` | `#2455E6` | Botón de acción principal (`primaryShade: 6`) |
| `primary_hover` | `#3565ED` | `#3565ED` | Hover del botón principal |
| `primary_pressed` | `#193EBC` | `#193EBC` | Pressed del botón principal |
| `on_primary` | `#FFFFFF` | `#FFFFFF` | Texto e icono sobre `primary` |
| `ai` | `#036A89` | `#73DCFF` | Texto e icono (`sparkles`) de funciones IA |
| `ai_surface` | `#E4F7FF` | `#101010` | Fondo de paneles y botones IA |
| `ai_border` | `#B8E6F5` | `#303030` | Borde (`1 px`) de contenedores IA |
| `success` | `#05744E` | `#34D399` | Completado / válido |
| `warning` | `#895300` | `#FBBF24` | Advertencia |
| `danger` | `#B5223B` | `#FF626F` | Error o acción destructiva |
| `info` | `#204CBF` | `#89ABFF` | Información neutra |

## 2. Matriz de estados obligatoria por control

| Control | `Active` | `Hovered` | `Pressed` | `Selected` | `Disabled` | `Focused` |
| --- | --- | --- | --- | --- | --- | --- |
| **Primario** | `primary` / `on_primary` | `primary_hover` | `primary_pressed` | — | `raised` / `disabled`, borde `line` | borde `focus` |
| **Secundario** | `surface` / `ink`, borde `line` | `surface_hover`, borde `line_strong` | `surface_pressed` | `selected` / `selected_ink` | `raised` / `disabled`, borde `line` | borde `focus` |
| **Ghost / Icono** | `None` / `icon` | `surface_hover` / `ink` | `surface_pressed` | `selected` / `selected_ink` | `None` / `disabled` | borde `focus` |
| **Nav Tab** | `None` / `nav_ink` | `nav_hover` / `ink` | `nav_hover` | `nav_active` / `nav_active_ink` | `None` / `disabled` | borde `focus` |
| **Botón IA** | `ai_surface` / `ai`, borde `ai_border` | `surface_hover` / `ai`, borde `ai` | `surface_pressed` / `ai` | `ai_surface`, borde `ai` | `raised` / `disabled` | borde `focus` |
