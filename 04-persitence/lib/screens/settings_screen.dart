import 'package:material_ui/material_ui.dart';
import 'package:persitence/core/app_config.dart';
import 'package:persitence/components/dark_mode.dart';
import 'package:persitence/components/font_scale.dart';
import 'package:persitence/components/language_selector.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppConfig.appBarTitle),
      body: Column(children: [DarkMode(), LanguageSelector(), FontScale()]),
    );
  }
}
