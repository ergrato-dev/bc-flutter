# 🔒 Política de Seguridad

## Versiones Soportadas

| Versión | Soportada |
| ------- | --------- |
| main    | ✅        |

## Reportar una Vulnerabilidad

La seguridad de este proyecto es importante para nosotros. Si descubres una vulnerabilidad de seguridad, te pedimos que la reportes de manera responsable.

### ⚠️ NO hacer público el reporte

Por favor, **NO** abras un issue público para reportar vulnerabilidades de seguridad.

### 📧 Cómo Reportar

1. **Abre un Security Advisory privado** en GitHub:
   - Ve a la pestaña "Security" del repositorio
   - Haz clic en "Report a vulnerability"
   - Completa el formulario con los detalles

2. **Incluye en tu reporte**:
   - Descripción detallada de la vulnerabilidad
   - Pasos para reproducir el problema
   - Impacto potencial
   - Sugerencias de solución (si las tienes)

### ⏱️ Tiempo de Respuesta

- **Confirmación inicial**: 48 horas
- **Evaluación**: 7 días
- **Resolución**: Dependiendo de la severidad

### 🎁 Reconocimiento

Agradecemos a todos los investigadores de seguridad que reportan vulnerabilidades de manera responsable. Tu nombre será incluido en nuestros agradecimientos (si lo deseas).

## Mejores Prácticas de Seguridad

Este bootcamp enseña las siguientes prácticas de seguridad:

### Validación de Datos

```dart
// ✅ Validar entradas de formularios explícitamente
String? validateEmail(String? value) {
  if (value == null || value.isEmpty) return 'El email es requerido';
  final regex = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');
  if (!regex.hasMatch(value)) return 'Email inválido';
  return null;
}
```

### Almacenamiento Seguro

```dart
// ✅ Tokens y credenciales en flutter_secure_storage (Keychain/Keystore)
final storage = FlutterSecureStorage();
await storage.write(key: 'access_token', value: token);

// ❌ NUNCA guardar tokens/credenciales en SharedPreferences (texto plano)
```

### Secretos y configuración

```dart
// ✅ --dart-define sirve para configuración que cambia por entorno, no para secretos
const apiBaseUrl = String.fromEnvironment('API_BASE_URL');

// ❌ NUNCA una clave secreta en la app: ni escrita en el código, ni por --dart-define, ni en un .env.
// Todo eso queda dentro del APK/IPA y se puede extraer. Las claves secretas viven en un backend.
```

### Inyección SQL

```dart
// ✅ Usar queries parametrizadas (sqflite / drift) — evita SQL injection
final result = await db.query('users', where: 'email = ?', whereArgs: [email]);

// ❌ NUNCA construir SQL con interpolación de strings
// await db.rawQuery("SELECT * FROM users WHERE email = '$email'");
```

### Comunicación con APIs

```dart
// ✅ HTTPS siempre
// ✅ El token de sesión se envía solo al host que lo emitió, nunca a otra API
// ✅ Certificate pinning en apps que manejan datos sensibles
// ✅ Nunca loguear tokens, contraseñas ni datos personales (usar solo datos sintéticos en dev)
```

## Dependencias

Mantenemos las dependencias actualizadas para evitar vulnerabilidades conocidas. Usamos:

- Versiones exactas en `pubspec.yaml` y `pubspec.lock` versionado, según [docs/stack-versions.md](docs/stack-versions.md)
- Ninguna versión publicada hace menos de 7 días
- `scripts/revisar_dependencias.py`, que consulta los avisos de [OSV](https://osv.dev/) y la antigüedad de cada
  paquete, también de los indirectos. El CI lo corre en las semanas ya migradas

---

Gracias por ayudar a mantener este proyecto seguro. 🛡️
