import 'package:material_ui/material_ui.dart';

abstract final class AppConfig {
  static final ValueNotifier<bool> isDarkModeNotifier = ValueNotifier<bool>(
    darkModeDefault.value,
  );

  static const ({String key, bool value}) darkModeDefault = (
    key: "darkMode",
    value: false,
  );
  static const ({String key, String value}) languageDefault = (
    key: "language",
    value: "ES",
  );
  static const Set<({String key, String value})> languages = {
    (key: "Español", value: "ES"),
    (key: "English", value: "EN"),
    (key: "Portugues", value: "PT"),
  };
  static const ({String key, double value}) fontSizeDefault = (
    key: "fontSize",
    value: 16,
  );

  static double fontSizeMinDefault = AppConfig.fontSizeDefault.value;
  static const double fontSizeMaxDefault = 48;

  static const Text appBarTitle = Text("Shared preferences");
  static const Text darkModeTitle = Text("Dark mode");
  static const Text languageTitle = Text("Language");
  static const String fontSizeTitle = "Font size";
}
