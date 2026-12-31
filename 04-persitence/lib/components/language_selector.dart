import 'package:material_ui/material_ui.dart';
import 'package:persitence/core/app_config.dart';
import 'package:persitence/core/preferences.dart';

class LanguageSelector extends StatefulWidget {
  const LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  String language = AppConfig.languageDefault.value;
  void onChangeLanguage(String? selectedLanguage) {
    if (selectedLanguage != null) {
      setState(() => language = selectedLanguage);
      Preferences.savePreferences(AppConfig.languageDefault.key, language);
    }
  }

  Future<void> languageInitialState() async {
    final String? savedLanguage = await Preferences.loadPreferences(
      AppConfig.languageDefault.key,
    );
    setState(() {
      language = savedLanguage ?? AppConfig.languageDefault.value;
    });
  }

  @override
  void initState() {
    super.initState();
    languageInitialState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, right: 24, bottom: 16, left: 24),
      child: DropdownButtonFormField<String>(
        initialValue: language,
        items: AppConfig.languages.map((locale) {
          return DropdownMenuItem<String>(
            value: locale.value,
            child: Text(locale.key),
          );
        }).toList(),
        onChanged: (String? lang) {
          onChangeLanguage(lang);
        },
        decoration: InputDecoration(label: AppConfig.languageTitle),
      ),
    );
  }
}
