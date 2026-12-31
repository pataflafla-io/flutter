import 'package:material_ui/material_ui.dart';

class BMIConfig {
  // AppBar config
  static const double appBarHeight = 64;
  static const String appBarMainTitle = "BMI - Calculator";
  static const String appBarMainResultTitle = "BMI - Result";
  // Gender
  static const String maleGenderTitle = "Male";
  static const maleIcon = Icons.male;
  static const String femaleGenderTitle = "Female";
  static const femaleIcon = Icons.female;
  // Height config (expressed in cm)
  static const int minHeight = 150;
  static const int maxHeight = 210;
  static const double selecteHeight = 175;
  static const String heightTitle = "Height";
  static const String heightUnit = "cms";
  // Age config
  static const int minAge = 18;
  static const int maxAge = 100;
  static const int selectedAge = 18;
  static const String ageTitle = "Age";
  // Weight config (expressed in kg)
  static const int minWeight = 50;
  static const int maxWeight = 130;
  static const int selectedWeight = 75;
  static const String weightTitle = "Weight";
  // Action buttons
  static const double actionButtonHeight = 60;
  static const String calculateTextButton = "Calculate";
  static const String finishTextButton = "Finish";
  static const String userResultText = "Your result";
  // BMI Index
  static const String low = "Low";
  static const String normal = "Normal";
  static const String overWeight = "Overweight";
  static const String obesity = "Obesity";
}
