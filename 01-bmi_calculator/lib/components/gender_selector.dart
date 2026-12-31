import 'package:imc_calculator/core/colors.dart';
import 'package:imc_calculator/core/config.dart';
import 'package:imc_calculator/core/sizes/icons.dart';
import 'package:imc_calculator/core/sizes/padding.dart';
import 'package:imc_calculator/core/sizes/radius.dart';
import 'package:imc_calculator/core/styles.dart';
import 'package:material_ui/material_ui.dart';

class GenderSelector extends StatefulWidget {
  const new({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {

  String? genderSelected;

  @override
  Widget build(BuildContext context) {
    // TODO: Componetizar Male/Female card
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                genderSelected = BMIConfig.maleGenderTitle;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                left: BMIPadding.medium,
                top: BMIPadding.medium,
                right: BMIPadding.small,
                bottom: BMIPadding.medium,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: genderSelected == BMIConfig.maleGenderTitle
                      ? BMIColors.backgroundComponentSelected
                      : BMIColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(BMIRadius.small),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(BMIPadding.xsMedium),
                  child: Column(
                    children: [
                      Icon(BMIConfig.maleIcon, size: BMIIconSize.large, color: Styles.iconColor),
                      Text(BMIConfig.maleGenderTitle, style: Styles.bodyText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                genderSelected = BMIConfig.femaleGenderTitle;
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(BMIPadding.medium),
              child: Container(
                decoration: BoxDecoration(
                  color: genderSelected == BMIConfig.femaleGenderTitle
                      ? BMIColors.backgroundComponentSelected
                      : BMIColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(BMIRadius.small),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(BMIPadding.xsMedium),
                  child: Column(
                    children: [
                      Icon(BMIConfig.femaleIcon, size: BMIIconSize.large, color: Styles.iconColor),
                      Text(BMIConfig.femaleGenderTitle, style: Styles.iconText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
