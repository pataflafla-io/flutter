import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:persitence/core/app_config.dart';
import 'package:persitence/core/preferences.dart';

class DarkMode extends StatefulWidget {
  const DarkMode({super.key});

  @override
  State<DarkMode> createState() => _DarkModeState();
}

class _DarkModeState extends State<DarkMode> {
  bool darkMode = AppConfig.darkModeDefault.value;
  void onChangeThemeMode(bool isDarkMode) {
    setState(() => darkMode = isDarkMode);
    AppConfig.isDarkModeNotifier.value = isDarkMode;
    Preferences.savePreferences(AppConfig.darkModeDefault.key, isDarkMode);
  }

  Future<void> darkModeInitialState() async {
    final bool? savedDarkMode = await Preferences.loadPreferences(
      AppConfig.darkModeDefault.key,
    );
    final initialValue = savedDarkMode ?? AppConfig.darkModeDefault.value;
    setState(() {
      darkMode = initialValue;
    });
    AppConfig.isDarkModeNotifier.value = initialValue;
  }

  @override
  void initState() {
    super.initState();
    darkModeInitialState();
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: AppConfig.darkModeTitle,
      value: darkMode,
      onChanged: (bool isModeDark) {
        onChangeThemeMode(isModeDark);
      },
    );
  }
}
