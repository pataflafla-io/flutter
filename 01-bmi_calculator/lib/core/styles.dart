import 'dart:ui';

import 'package:imc_calculator/core/colors.dart';
import 'package:imc_calculator/core/sizes/fonts.dart';
import 'package:imc_calculator/core/sizes/radius.dart';
import 'package:material_ui/material_ui.dart';

class Styles {
  static const Color iconColor = BMIColors.bodyColor;
  static const TextStyle iconText = TextStyle(
    color: BMIColors.bodyColor,
    fontSize: BMIFontSize.small,
  );

  static const TextStyle appBar = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: BMIFontSize.small,
  );

  static const TextStyle bodyText = TextStyle(
    color: BMIColors.bodyColor,
    fontSize: BMIFontSize.xxsMedium,
  );
  static const TextStyle resultTitle = TextStyle(fontSize: BMIFontSize.xsLarge);

  static ButtonStyle elevatedButton = ButtonStyle(
    backgroundColor: WidgetStatePropertyAll(BMIColors.accent),
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BMIRadius.xsSmall),
      ),
    ),
  );

  static const TextStyle actionButtonText = TextStyle(
    fontSize: BMIFontSize.medium,
  );
}
