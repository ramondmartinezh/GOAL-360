# GOAL 360° — versión inicial

1. En Supabase crea un proyecto institucional autorizado. Ejecuta schema.sql una sola vez en SQL Editor. Desactiva registro público en Authentication. Crea usuarios autorizados desde el panel de administración. Para cada usuario, copia su UUID y ejecuta `insert into public.national_members(user_id) values ('UUID-AQUI');`.
2. En config.js coloca la URL del proyecto y la clave publicable (anon o publishable), nunca una clave secreta/service_role.
3. Crea un repositorio GitHub, sube index.html, app.js, config.js y README.md. En Settings > Pages selecciona Deploy from a branch, main, /root. El código público no debe contener datos privados. No subas exportaciones de registros.
4. Prueba con un usuario autorizado, otro no autorizado y una sesión anónima; verifica lectura, escritura y aislamiento. No cargues datos reales hasta revisión institucional.
5. El modo demostración funciona sin Supabase mediante un servidor HTTP local (`python -m http.server 8000` en esta carpeta). No conserva cambios al salir. Los módulos comparten un registro genérico; todavía no son sistemas especializados. No se ha importado el tablero anterior. No incluye automatización diaria, integración Drive, auditoría, cálculos de avance ni recuperación de contraseña. Las metas están incorporadas; los avances requieren validación.
