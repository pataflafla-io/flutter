import 'package:imc_calculator/core/colors.dart';
import 'package:imc_calculator/core/config.dart';
import 'package:imc_calculator/core/sizes/fonts.dart';
import 'package:imc_calculator/core/sizes/padding.dart';
import 'package:imc_calculator/core/sizes/radius.dart';
import 'package:imc_calculator/core/styles.dart';
import 'package:imc_calculator/utils/get_results.dart';
import 'package:material_ui/material_ui.dart';

class Result extends StatelessWidget {
  final double height;
  final int weight;

  const new({super.key, required this.height, required this.weight});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BMIColors.background,
      appBar: appBar(),
      body: bodyContent(context, height, weight),
    );
  }

  AppBar appBar() {
    return AppBar(
      backgroundColor: BMIColors.appBarBackground,
      foregroundColor: BMIColors.appBarForeground,
      titleTextStyle: Styles.appBar,
      centerTitle: false,
      toolbarHeight: BMIConfig.appBarHeight,
      title: Text(BMIConfig.appBarMainResultTitle),
    );
  }
}

Padding bodyContent(BuildContext context, double height, int weight) {
  final GetResults bmi = GetResults(height: height, weight: weight);
  final bmiResult = bmi.getResult();
  return Padding(
    padding: const EdgeInsets.only(
      top: BMIPadding.medium,
      right: BMIPadding.medium,
      bottom: BMIPadding.large,
      left: BMIPadding.medium,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: BMIColors.backgroundComponent,
              borderRadius: BorderRadius.circular(BMIRadius.small),
            ),
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(BMIConfig.userResultText, style: Styles.resultTitle),
                Text(
                  bmiResult.toStringAsFixed(2),
                  style: TextStyle(color: bmi.getIndexColor(bmiResult), fontSize: BMIFontSize.xlLarge),
                ),
                Text("Descripcion"),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: BMIPadding.medium),
          child: SizedBox(
            height: BMIConfig.actionButtonHeight,
            width: double.infinity,
            child: ElevatedButton(
              style: Styles.elevatedButton,
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                BMIConfig.finishTextButton,
                style: Styles.actionButtonText,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
