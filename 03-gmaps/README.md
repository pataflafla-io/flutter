# Google Maps Integration

Tercera mini aplicación desarrollada con Flutter.

En este experimento exploré la integración de Google Maps en una aplicación multiplataforma, utilizando el plugin `google_maps_flutter` y algunas de las funcionalidades que ofrece el SDK.

Además de incorporar el mapa, aproveché para experimentar con distintos widgets de Flutter, como `AlertDialog`, y explorar algunas de las posibilidades de interacción que ofrece Google Maps, como la incorporación de markers.

## ¿Qué exploré y aprendí?

- Profundización en Dart y Flutter.
- Integración de Google Maps mediante el plugin `google_maps_flutter`.
- Configuración del SDK de Google Maps para Android e iOS.
- Incorporación y personalización de markers en el mapa.
- Exploración de widgets de Flutter, como `AlertDialog`.

## Configuración

Para que la aplicación funcione correctamente, es necesario configurar una API Key de Google Maps para cada plataforma.

### iOS

Archivo: `ios/Runner/AppDelegate.swift`

Agregar la importación de Google Maps y registrar la API Key:

```swift
import Flutter
import UIKit
import GoogleMaps

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("<YOUR_GOOGLE_MAPS_API_KEY>")
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
```

### Android

Archivo: `android/app/src/main/AndroidManifest.xml`

Agregar la API Key dentro del elemento `application`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="gmaps"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="<YOUR_GOOGLE_MAPS_API_KEY>" />

        ...
    </application>
</manifest>
```

**Importante:** reemplazar `<YOUR_GOOGLE_MAPS_API_KEY>` por una API Key válida, habilitando previamente los servicios correspondientes en Google Cloud Console.

## Estado

Experimento de aprendizaje. La configuración de Google Maps requiere credenciales propias para cada entorno de ejecución.