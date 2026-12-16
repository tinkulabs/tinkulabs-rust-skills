# Preferencias y directorios

Resuelve las rutas con [`ProjectDirs::from("com", "tinkulabs", ConfigurationName)`](https://docs.rs/directories/6.0.0/directories/struct.ProjectDirs.html). La única persistencia activa de la base es `config_dir()/settings.toml`. En Windows, por ejemplo, `%APPDATA%\tinkulabs\TinkuPdf\config\settings.toml`. No uses el directorio de instalación como fallback.

| Uso | Ruta o almacenamiento |
| --- | --- |
| Preferencias | `config_dir()`; versionadas y por usuario |
| Caché regenerable | `cache_dir()` |
| Datos locales duraderos | `data_local_dir()` |
| Logs persistentes futuros | `state_dir()/logs`, o `data_local_dir()/logs` sin `state_dir`; hoy `tracing` escribe en la salida de diagnóstico |
| Temporales futuros de procesamiento | `runtime_dir()/tmp` si existe o temporales únicos del SO; elimina tras su uso |
| Credenciales futuras | Almacén protegido del SO, nunca TOML; servicio identificado por el Application ID |

Oscuro es el valor predeterminado cuando falta el archivo. La lectura no crea archivos. Si los datos son inválidos, usa el valor por defecto y conserva el original; al guardar explícitamente, escribe primero un respaldo `settings.invalid-*.toml`. Los esquemas no soportados se protegen contra escritura. La ausencia de versión se considera la forma heredada (v0); se escribe v1 `schema_version = 1` al guardar. Para evolucionar, agrega una rama de migración comprobable y conserva fixtures de cada versión soportada.

Las instancias de esta aplicación coordinan el guardado mediante `settings.lock`. La última escritura válida gana. Serializa en un temporal del mismo directorio, sincroniza su contenido y reemplaza el destino de forma atómica; no se garantiza durabilidad ante un apagado abrupto. El temporal queda junto al destino para poder realizar el reemplazo en el mismo sistema de archivos. Un error al guardar mantiene el tema aplicado y muestra un aviso. No se exige una cuenta, red o servicio remoto.
