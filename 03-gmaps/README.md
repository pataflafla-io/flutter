# GMAPS

Aplicación muy simple en la que expereimenté integrando Google Maps, además, aproveché para explorar algunos widgets de Flutter (_AlertDialog, etc_), así como jugar con las opciones que ofrece el SDK de Google Maps como el añadir markers.

## ¿Qué aprendí?

- Profundicé conocimientos en Dart
- Google Maps Flutter plugin
- Integración de Google Maps

### Nota:

Para que funcione correctame es necesario agregar la API KEY correspondiente a Google Maps en las plataformas donde la aplicación vaya a correr.

IOS (_archivo: ios > Runner > AppDelegate.swift_):
```Swift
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

Android (_archivo: android > app > src > main > AndroidManifest.xml_):
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="gmaps"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        ...
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="<YOUR_GOOGLE_MAPS_API_KEY>" />
            ...
    </application>
```
