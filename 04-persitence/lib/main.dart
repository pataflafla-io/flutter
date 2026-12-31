import 'package:material_ui/material_ui.dart';
import 'package:persitence/core/app_config.dart';
import 'package:persitence/screens/settings_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppConfig.isDarkModeNotifier,
      builder: (context, isDark, _) {
        return MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          home: SettingsScreen(),
        );
      },
    );
  }
}
