import 'package:imc_calculator/core/colors.dart';
import 'package:imc_calculator/core/config.dart';
import 'package:imc_calculator/core/styles.dart';
import 'package:imc_calculator/screens/home.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: BMIColors.appBarBackground,
          foregroundColor: BMIColors.appBarForeground,
          titleTextStyle: Styles.appBar,
          centerTitle: false,
          toolbarHeight: BMIConfig.appBarHeight,
          title: Text(BMIConfig.appBarMainTitle),
        ),
        backgroundColor: BMIColors.background,
        body: HomeScreen(),
      ),
    );
  }
}