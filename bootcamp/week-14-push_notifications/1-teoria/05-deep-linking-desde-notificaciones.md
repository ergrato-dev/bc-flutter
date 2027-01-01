# Deep Linking desde Notificaciones

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo codificar a dónde debe navegar la app en el `data` payload de un mensaje
- Cómo conectar los tres callbacks de mensajes con `go_router`
- Por qué el caso terminated debe esperar a que el inicio esté montado
- Cómo evitar navegar dos veces por el mismo mensaje

## 📋 Conceptos Clave

### 1. El payload lleva la ruta, no la UI

Un mensaje FCM tiene dos partes: `notification` (título/cuerpo, lo que ve el usuario) y `data`
(pares clave-valor invisibles). El deep linking se resuelve leyendo `data`, nunca parseando el
texto de la notificación:

![Flujo desde el toque de la notificación hasta la navegación](../0-assets/02-notification-tap-deeplink-flow.svg)

```dart
// Convención de este proyecto: data = {'type': 'item_detail', 'itemId': '42'}
void _handleNotificationTap(RemoteMessage message) {
  final type = message.data['type'];
  final itemId = message.data['itemId'];

  if (type == 'item_detail' && itemId != null) {
    _router.push('/items/$itemId');
  }
}
```

### 2. Conectar `onMessageOpenedApp` (background → foreground)

```dart
FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);
```

Este stream solo emite cuando la app **ya existía** en memoria (background) y el usuario tocó la
notificación para traerla al frente — con `GoRouter` ya inicializado, `_router.push(...)`
funciona de inmediato.

### 3. Conectar `getInitialMessage()` (terminated → foreground)

Cuando el toque arranca la app, todavía no hay pantalla ni, quizá, sesión cargada. Navegar demasiado pronto falla de
dos maneras: el guard manda al login y la ruta se pierde, o el detalle queda sin pantalla a la que volver. Por eso se
guarda la ruta y se navega cuando el inicio ya está montado:

```dart
class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _listenToTaps(); // el router ya muestra el inicio: se puede navegar y volver
  }

  Future<void> _listenToTaps() async {
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) _handleNotificationTap(initialMessage);
  }
}
```

En el proyecto, el repositorio emite la ruta en un `StreamController` **sin** `.broadcast()`: así la guarda hasta que
alguien escucha. `openNotificationRoutes()` (`app_router.dart`) espera a que el router salga del login y entonces navega.

### 4. El toque en una notificación local

La notificación que mostraste tú en foreground (teoría 03) no pasa por FCM: ninguno de los dos callbacks anteriores se
entera de su toque. Se guarda la ruta en `payload` y se recibe en `initialize()`:

```dart
await android?.initialize(
  settings: const AndroidInitializationSettings('@mipmap/ic_launcher'),
  onDidReceiveNotificationResponse: (response) => openRoute(response.payload),
);
// ...y al mostrarla: android?.show(..., payload: '/items/42')
```

> 💡 Queda un caso: la notificación local se mostró, el usuario cerró la app y después la tocó. Lo cubre
> `getNotificationAppLaunchDetails()`. El proyecto no lo exige.

### 5. Evitar navegar dos veces

`onMessageOpenedApp` y `getInitialMessage()` son mutuamente excluyentes por diseño — un mismo
toque solo dispara uno de los dos, según si la app ya vivía en memoria o no. No hace falta
deduplicar manualmente, pero sí evitar suscribirse a `onMessageOpenedApp` más de una vez (por
ejemplo, si el widget que lo hace se reconstruye).

### 6. Casos de Uso Móvil

Instagram navega directamente al post o al chat mencionado en la notificación, no a la pantalla
de inicio — el `data` payload lleva el ID exacto del recurso, igual que el patrón de `itemId`
usado aquí.

## ⚠️ Errores Comunes

- **Parsear el texto de `notification.body`** para decidir la ruta: es texto para humanos, puede
  cambiar de redacción — usa siempre el `data` payload, pensado para máquinas.
- **Navegar antes de que el router muestre el inicio**: la ruta se pierde en el login o queda sin botón de volver.
- **Olvidar la notificación local**: se muestra en foreground, pero al tocarla no pasa nada.
- **Suscribirse a `onMessageOpenedApp` dentro de `build()`**: crea una nueva suscripción en cada
  rebuild — hazlo una sola vez en `initState()` o en un servicio de inicialización.

## 📚 Recursos Adicionales

- [FCM — Mensajes con datos](https://firebase.google.com/docs/cloud-messaging/concept-options#notifications_and_data_messages)
- [go_router — Redirection](https://pub.dev/documentation/go_router/latest/topics/Redirection-topic.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Por qué el deep link usa `data`, no `notification`
- [ ] Qué diferencia a `onMessageOpenedApp` de `getInitialMessage()`
- [ ] Por qué el mensaje inicial espera a que el inicio esté montado
