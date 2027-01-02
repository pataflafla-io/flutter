# Preferences & Persistence

Cuarta mini aplicación desarrollada con Flutter.

En este experimento me enfoqué en explorar mecanismos de persistencia local para almacenar preferencias del usuario y conservar determinadas configuraciones entre sesiones de la aplicación.

Además, aproveché para experimentar con la gestión dinámica del tema visual (light/dark), utilizando `ValueNotifier` para reflejar los cambios en la interfaz, y con herramientas para personalizar la identidad visual de la aplicación.

## ¿Qué exploré y aprendí?

- Profundización en Dart y Flutter.
- **SharedPreferences:** utilización del plugin para almacenar y recuperar preferencias simples de forma persistente en las distintas plataformas.
- **Gestión de temas:** alternancia entre los modos light y dark.
- **ValueNotifier:** gestión reactiva de valores y actualización de la interfaz ante cambios de estado.
- **Flutter Launcher Icons:** utilización de una herramienta CLI para generar y configurar los íconos de la aplicación.

## ToDo

- Implementar soporte multilenguaje (internacionalización / i18n), permitiendo cambiar el idioma de la aplicación y reflejarlo en la interfaz.
- Revisar y ajustar la escala y el tamaño de las fuentes para mejorar la experiencia de usuario.