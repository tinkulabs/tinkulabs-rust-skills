# Seguridad y privacidad

- Mantén la ejecución local. No introduzcas telemetría, backend requerido, pruebas con cuentas reales ni descarga de recursos de ejecución sin una decisión explícita.
- No guardes API keys, tokens OAuth, correos o secretos en TOML, Git, logs ni mensajes de error. Los eventos deben usar campos estructurados de riesgo bajo y no revelar contenido ni rutas de usuario.
- Usa las rutas por usuario de `ProjectDirs` y temporales únicos. Si más adelante hay importación de archivos, valida entradas y límites de tamaño y separa las operaciones de escritura del procesamiento. Los respaldos inválidos son datos privados locales; no los adjuntes a informes automáticamente.
- Añade credenciales mediante una integración con el almacén del SO (Credential Manager en Windows, Keychain en macOS o Secret Service en Linux), con alcance mínimo y borrado al cerrar sesión. La autorización comercial debe ser independiente de la autenticación.
- Usa las credenciales existentes de Git/SSH/GitHub; no imprimas secretos ni los incluyas en URLs. El CI necesita solo lectura del contenido. Si se activa Velopack más adelante, valida firma y procedencia, preserva datos por usuario y separa canales. La plantilla no registra actualizaciones ni publica releases.
