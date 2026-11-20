# EPAE

Aplicación móvil Flutter para el registro de asistencias del CETPRO EPAE.

## Autenticación de prueba

Mientras no esté disponible el backend, se puede activar un mock de la API de
autenticación para probar el inicio de sesión, la restauración de sesión y el
cierre de sesión. El mock intercepta localmente las rutas `/api/v1/auth/*`;
no requiere un servidor ni conexión a internet.

Ejecuta la aplicación en modo debug con:

```shell
flutter run --dart-define=USE_MOCK_AUTH=true
```

Cuentas disponibles:

| Rol | DNI | Contraseña |
| --- | --- | --- |
| Estudiante | `12345678` | `Demo1234` |
| Estudiante | `70302213` | `Estudiante1234` |
| Docente | `87654321` | `Demo1234` |

El mock está desactivado por defecto y la aplicación impide activarlo en una
compilación release. Para volver a la API configurada en `API_BASE_URL`, ejecuta
sin `--dart-define=USE_MOCK_AUTH=true`.
