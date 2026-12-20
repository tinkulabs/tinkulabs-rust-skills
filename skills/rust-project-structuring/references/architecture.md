# Arquitectura y extensiones

El workspace es virtual. `desktop → engine` y `desktop → platform`; `engine` y `platform` son independientes.

- **desktop** compone la aplicación nativa. `app` inicia Iced; `state` y `message` expresan la interacción; `update` aplica eventos y devuelve tareas; `view`, `components`, `theme` e `icons` representan la interfaz. Extrae `screens/` cuando haya una segunda pantalla o un flujo que lo justifique.
- **engine** contiene modelos, validaciones, servicios y errores de dominio, sin Iced, runtime, red ni rutas de sistema para empezar. El único modelo inicial es la sesión de invitado y su plan. Añade `models/`, `services/` y `errors/` cuando existan responsabilidades reales.
- **platform** encapsula configuración, rutas y logs. Al crecer, separa almacenamiento, servicios del SO y credenciales protegidas. El trabajo bloqueante se adapta a tareas Iced/Tokio desde `desktop`; evita operaciones intensivas en `view` o `update`.

## Cuenta y modelo comercial

`Session` describe si hay sesión; `Plan` expresa la oferta comercial. Una futura licencia representa una concesión verificable (p. ej. Lifetime); los permisos se derivan mediante una política explícita por funcionalidad. No infieras permisos a partir de un correo, avatar o etiqueta `Pro`. Hoy el plan Free no restringe la base y el invitado funciona sin red. El panel no ofrece acciones de autenticación hasta contar con un flujo real.

## Integración de futuras skills

| Skill | Integración prevista |
| --- | --- |
| `rust-authentication` | API de sesión en `engine`, adaptadores de email/OAuth y almacén seguro en `platform`; avatar, nombre, correo y cierre de sesión desde `desktop`. Cuenta compartida con consentimiento y alcance explícito. |
| `rust-license-management` | Modelo de licencia Lifetime, permisos y política Free/Pro en `engine`; verificación y dispositivos mediante adaptadores; presentación en cuenta. |
| `rust-auto-updater` | Adaptador Velopack en `platform`; `desktop` comunica estados y pide confirmación. Mantener semver, ID, canales estable/beta, migraciones de datos y rollback. Usar GitHub Releases como distribución cuando se autorice, validar firma y procedencia, y probar los deltas y el fallback completo. |
| `tinku-iced-ui` | Implementar pantallas, barras, paneles, estados e IA en `crates/desktop` con tokens Tinku Pure Black / Light. |
| `rust-design-system` | Extraer tokens, iconos y componentes Iced de `desktop` a una dependencia compartida cuando exista un segundo consumidor. |
| `rust-ai-integration` | Casos de uso en `engine`, proveedores locales o remotos opcionales en adaptadores y tareas cancelables en `desktop`. |
| `rust-mcp-integration` | Cliente en `platform`, permisos por operación y adaptadores a casos de uso de `engine`. |
| `rust-local-storage` | Persistencia bajo rutas de datos locales; mantener configuración, caché y datos recuperables separados. |
| `rust-windows-packaging` | Registrar AppUserModelID y accesos directos coherentes; metadatos del publisher, firma de ejecutable e instalador. |
| `rust-testing` | Tests de dominio en `engine`, persistencia con temporales en `platform` y recorridos de interfaz en `desktop`. |
| `rust-security` | Evaluar fronteras, revisión de dependencias, secretos, credenciales, CI, firma y actualizaciones. |
