import 'dart:ui';

import 'package:imc_calculator/core/colors.dart';
import 'package:imc_calculator/core/config.dart';

class GetResults {
  double height;
  int weight;

  GetResults({required this.height, required this.weight});

  double getResult() {
    final double fixedHeight = height / 100;
    return weight / (fixedHeight * fixedHeight);
  }

  Color getIndexColor(double bmi) {
    print(bmi);
    return switch (bmi) {
      < 18.5 => BMIColors.low,
      < 24.9 => BMIColors.normal,
      < 29.9 => BMIColors.overWeight,
      _ => BMIColors.obesity,
    };
  }

  String getIndexText(double bmi) => switch (bmi) {
    < 18.5 => BMIConfig.low,
    < 24.9 => BMIConfig.normal,
    < 29.99 => BMIConfig.overWeight,
    _ => BMIConfig.obesity,
  };
}
