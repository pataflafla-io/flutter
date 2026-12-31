import 'package:material_ui/material_ui.dart';
import 'package:persitence/core/app_config.dart';
import 'package:persitence/core/preferences.dart';

class FontScale extends StatefulWidget {
  const FontScale({super.key});

  @override
  State<FontScale> createState() => _FontScaleState();
}

class _FontScaleState extends State<FontScale> {
  double fontSize = AppConfig.fontSizeDefault.value;
  void onChangeFontsize(double fontsize) {
    setState(() => fontSize = fontsize);
    Preferences.savePreferences(AppConfig.fontSizeDefault.key, fontsize);
  }

  Future<void> fontSizeInitialState() async {
    final double? savedFontSize = await Preferences.loadPreferences(
      AppConfig.fontSizeDefault.key,
    );
    setState(() {
      fontSize = savedFontSize ?? AppConfig.fontSizeDefault.value;
    });
  }

  @override
  void initState() {
    super.initState();
    fontSizeInitialState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("${AppConfig.fontSizeTitle}: ${fontSize.toStringAsFixed(0)}"),

        Slider(
          value: fontSize,
          min: AppConfig.fontSizeMinDefault,
          max: AppConfig.fontSizeMaxDefault,
          onChanged: (double fontSize) {
            onChangeFontsize(fontSize);
          },
        ),
      ],
    );
  }
}
