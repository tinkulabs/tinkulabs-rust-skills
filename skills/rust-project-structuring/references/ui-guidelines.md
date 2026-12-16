# Sistema de diseño en Iced

La plantilla declara en `theme.rs` la paleta, tipografía, espaciado, radio, tamaños lógicos y estilos. Usa `components.rs` y añade variantes semánticas antes de repetir estilos. Usa SVG lineales locales y sin referencias externas; `assets/branding/mark.svg` es la marca provisional reemplazable. Iced usa unidades lógicas para el escalado.

| Token | Oscuro (predeterminado) | Claro |
| --- | --- | --- |
| Fondo | `#0D1117` | `#F5F7FA` |
| Superficie | `#161B22` | `#FFFFFF` |
| Elevado | `#21262D` | `#EEF2F7` |
| Borde | `#30363D` | `#DDE3EA` |
| Texto | `#F0F6FC` | `#111827` |
| Texto secundario | `#A1AAB8` | `#52627A` |

Azul eléctrico `#0066FF`, hover de marca `#0052CC`, acento `#3385FF`. Usa los tokens apropiados para bordes, iconos y foco; evita usar el color de marca sin comprobar el contraste como texto de tamaño normal. La prueba de contrato exige 4,5:1 en texto y 3:1 en focus/icono contra los fondos usados; el texto identifica errores incluso sin color. `hover`, `pressed`, `disabled` y foco tienen estados visuales discretos.

## Barra superior de las apps Tinku

- Usa una fila compacta de 46 unidades lógicas, a todo el ancho y pegada al borde superior. Separa el área de trabajo con una línea fina; reserva las tarjetas, márgenes exteriores y superficies elevadas para el contenido.
- A la izquierda van la marca y el nombre del producto en negrita. Si el producto necesita búsqueda o pestañas reales, intégralas en el espacio central con un separador discreto tras la marca. Deja un área libre para arrastrar la ventana en Windows.
- Agrupa a la derecha el selector sol/luna, Configuración y Cuenta como botones de icono con descripción al pasar el puntero. Mantén una jerarquía clara: si el producto tiene una acción principal, puede llevar texto y color de marca; las acciones secundarias se mantienen discretas.
- En Windows, la fila es también la barra de título: coloca Minimizar, Maximizar/Restaurar y Cerrar al extremo derecho. El área de marca y el espacio libre sirven para arrastrar, hacer doble clic para maximizar o restaurar y abrir el menú del sistema con clic derecho. En macOS y Linux, usa la misma barra compacta de aplicación con los controles de ventana del sistema.

`Tab` y `Shift+Tab` recorren los controles disponibles, `Enter` o `Espacio` activa el foco y `Esc` cierra el panel y oculta el aviso. Es foco explícito de la barra, porque el botón estándar de Iced 0.14 no expone foco; al añadir campos o pantallas coordina ese recorrido con su foco nativo. Evalúa lectores de pantalla al ampliar la navegación; el foco visible no sustituye una integración de accesibilidad del SO.

El tema se aplica al estado de presentación sin reiniciar el área de trabajo; se guarda mediante una tarea. El panel de cuenta solo describe la sesión invitada y el plan. Mantén visibles la versión y los avisos de carga/guardado/error; evita dashboards de ejemplo o estados simulados.
