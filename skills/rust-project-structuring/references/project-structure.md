# Generación e identidad

El destino es la carpeta actual de un sistema de archivos. El nombre debe ser ASCII minúsculo, con prefijo `tinku-`, segmentos alfanuméricos separados por un solo guion, cada segmento comenzando por letra, y máximo 50 caracteres en total.

| Valor | Regla | `tinku-pdf` | `tinku-stream` |
| --- | --- | --- | --- |
| `@@REPOSITORY@@` | Nombre de carpeta, también nombre de binario Cargo | `tinku-pdf` | `tinku-stream` |
| `@@PRODUCT@@` | `Tinku ` + segmentos con inicial mayúscula; `ai`, `api`, `cli`, `gui`, `mcp`, `pdf`, `ui` en mayúsculas | Tinku PDF | Tinku Stream |
| `@@APP_ID@@` | `com.tinkulabs.` + sufijo original, también AppUserModelID | `com.tinkulabs.pdf` | `com.tinkulabs.stream` |
| `@@CONFIG_NAME@@` | `Tinku` + segmentos con inicial mayúscula y guiones entre ellos para distinguir nombres en sistemas insensibles a mayúsculas | TinkuPdf | TinkuStream |

Empresa y publisher: `Tinku Labs`; organización para rutas y repositorios: `tinkulabs`. Ejemplo compuesto: `tinku-pdf-tools` → `Tinku PDF Tools`, `com.tinkulabs.pdf-tools`, `TinkuPdf-Tools`. Después de inicializar, considera estos valores parte de la compatibilidad: un cambio de nombre visible no mueve datos ni cambia ID. Si se renombra la carpeta, conserva los identificadores y adapta la detección manualmente. El manifiesto de `desktop` declara los valores para empaquetado; no registra el AppUserModelID en Windows.

## Preflight y colisiones

- **Carpeta nueva o con documentación**: admite archivos no relacionados, incluso Git y directivas del agente. Enumera todos los destinos de la plantilla; verifica tipos y rechaza enlaces/junctions en ellos. Conserva los archivos que ya existan, sin reescribirlos ni cambiar permisos. El script informa las versiones divergentes y nada publica si detecta un conflicto estructural durante el preflight.
- **Rust existente**: un `Cargo.toml` sin el marcador exacto en la primera línea, un manifiesto ancestro o descendiente, un lockfile huérfano o un archivo fuente que se solape con la base se tratan como adaptación manual. La búsqueda descendiente omite directorios con prefijo `.`, `target`, `node_modules` y enlaces. Conserva paquetes y APIs existentes; para integrar la base, añade miembros de forma explícita, resuelve nombres y dependencias y prueba el comportamiento anterior. No pongas el marcador de generación en un manifiesto adaptado solo para sortear el preflight.
- **Repetición**: el marcador `# tinkulabs: rust-project-structuring / <repositorio>` identifica la base y bloquea por defecto una carpeta renombrada. Solo crea archivos ausentes. Las mejoras de versiones posteriores se integran mediante un diff revisado. La plantilla no incluye archivos de bloqueo: Cargo los genera.
- **Escritura**: resuelve y renderiza todo antes de tocar destinos; escribe primero `Cargo.toml` y cada archivo mediante un temporal exclusivo en el mismo directorio con movimiento sin reemplazo. Un archivo creado por otro proceso durante la escritura provoca una salida sin sobreescritura; vuelve a inspeccionar y repite para completar un subconjunto.

La plantilla contiene solamente archivos con contenido. Abre nuevos directorios de fuentes, fuentes tipográficas, imágenes u otros recursos cuando haya un consumidor. La [plantilla de AGENTS.md](../assets/templates/AGENTS.md.tmpl) define instrucciones para el proyecto generado.
