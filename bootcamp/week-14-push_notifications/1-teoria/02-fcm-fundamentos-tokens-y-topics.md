# Fundamentos de FCM: Registro y Topics

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué es el FID y cómo obtenerlo con `register()` y `onRegistered`
- Cuándo cambia y por qué el backend debe actualizarlo
- Qué es un topic y cuándo conviene usarlo en vez de un FID
- Cómo enviar un mensaje de prueba desde la consola de Firebase

## 📋 Conceptos Clave

### 1. El FID — identidad de esta instalación

Cada instalación de la app se registra en FCM con su **FID** (*Firebase Installation ID*). Un backend que quiera
notificar a un usuario necesita guardar el FID de su dispositivo.

```dart
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

Future<void> registerDevice() async {
  // Primero se escucha y después se registra: si no, el evento se pierde.
  FirebaseMessaging.instance.onRegistered.listen((fid) {
    if (kDebugMode) debugPrint('FID: $fid');
    // Aquí lo enviarías a tu backend, asociado al usuario con sesión.
  });
  await FirebaseMessaging.instance.register();
}
```

> 💡 **En tutoriales verás `getToken()` y `onTokenRefresh`**: es la API anterior, obsoleta en `firebase_messaging` 17.
> Hace lo mismo con otro identificador, el *registration token*. Las dos no conviven: al activar el registro por FID
> (teoría 01), `getToken()` falla.

### 2. El FID cambia

Cambia si el usuario reinstala la app, borra sus datos o restaura un backup en otro dispositivo. `onRegistered` vuelve
a emitir en cada registro: el backend debe **reemplazar** el valor guardado y anotar la fecha, para descartar los
dispositivos que llevan meses sin aparecer.

### 3. El FID en los logs

Quien tenga el FID y las credenciales de tu backend puede escribirle a ese dispositivo, y el log de un celular lo puede
leer cualquiera que lo conecte a un computador. Por eso se imprime solo con `kDebugMode`: en release esa línea no
existe.

### 4. Topics — enviar a muchos sin conocer su FID

Un **topic** es un canal de suscripción. Un mensaje enviado al topic llega a todos los suscritos, sin que el backend
guarde la lista:

```dart
Future<void> subscribeToPromotions() =>
    FirebaseMessaging.instance.subscribeToTopic('promotions');

Future<void> unsubscribeFromPromotions() =>
    FirebaseMessaging.instance.unsubscribeFromTopic('promotions');
```

| Necesitas notificar... | Usa |
|---|---|
| A un usuario específico ("tu pedido #123 fue enviado") | **FID** guardado en tu backend |
| A todos los interesados en una categoría ("nueva promoción de electrónica") | **Topic** |
| A todos los usuarios de la app | Topic general (ej. `all-users`) |

> ⚠️ Cualquier instalación puede suscribirse a cualquier topic. No envíes por ahí datos privados.

### 5. Enviar un mensaje de prueba

Sin backend propio, en [Firebase Console](https://console.firebase.google.com/): **Messaging** → crea una campaña de
mensajes de notificación → escribe el texto → **Enviar mensaje de prueba** → pega el FID. Es la forma más rápida de
comprobar que la app recibe mensajes.

### 6. Casos de Uso Móvil

Una app de podcasts usaría topics para "nuevo episodio" (un topic por podcast) y el FID para "tu descarga terminó",
que solo interesa al dispositivo que la inició.

## ⚠️ Errores Comunes

- **Guardar el FID una sola vez**: el backend termina escribiendo a una instalación que ya no existe.
- **Llamar `register()` antes de escuchar `onRegistered`**: el registro funciona, pero nadie recibe el FID.
- **Confundir topic con "canal de notificación" de Android**: el topic vive en el servidor de FCM; el
  `NotificationChannel` es una categoría dentro del dispositivo (teoría 03).

## 📚 Recursos Adicionales

- [FCM — Empezar en Flutter](https://firebase.google.com/docs/cloud-messaging/flutter/get-started)
- [FCM — Gestión de registros](https://firebase.google.com/docs/cloud-messaging/manage-tokens)
- [FCM — Topics](https://firebase.google.com/docs/cloud-messaging/topic-messaging)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué identifica el FID y por qué puede cambiar
- [ ] Por qué solo se imprime en modo debug
- [ ] Cuándo usar un topic en vez de un FID
