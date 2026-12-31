import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';
import 'package:imc_calculator/core/config.dart';
import 'package:imc_calculator/core/sizes/padding.dart';
import 'package:imc_calculator/core/styles.dart';
import 'package:imc_calculator/screens/result.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int minHeight = BMIConfig.minHeight;
  int maxHeight = BMIConfig.maxHeight;
  double selectedHeight = BMIConfig.selecteHeight;
  void onChangeHeight(double newHeight) {
    setState(() {
      selectedHeight = newHeight;
    });
  }

  int userAge = BMIConfig.minAge;
  void onDecrementAge() {
    setState(() {
      if (userAge == BMIConfig.minAge) {
        userAge = BMIConfig.minAge;
      } else {
        userAge--;
      }
    });
  }

  void onIncrementAge() {
    setState(() {
      if (userAge == BMIConfig.maxAge) {
        userAge = BMIConfig.maxAge;
      } else {
        userAge++;
      }
    });
  }

  int userWeight = BMIConfig.selectedWeight;
  void onDecrementWeight() {
    setState(() {
      if (userWeight == BMIConfig.minWeight) {
        userWeight = BMIConfig.minWeight;
      } else {
        userWeight--;
      }
    });
  }

  void onIncrementWeight() {
    setState(() {
      if (userWeight == BMIConfig.maxWeight) {
        userWeight = BMIConfig.maxWeight;
      } else {
        userWeight++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(),
        HeightSelector(
          minHeight: minHeight,
          maxHeight: maxHeight,
          selectedHeight: selectedHeight,
          onChangeHeight: (newHeight) {
            onChangeHeight(newHeight);
          },
        ),
        Padding(
          padding: const EdgeInsets.all(BMIPadding.medium),
          child: Row(
            children: [
              Expanded(
                child: NumberSelector(
                  title: BMIConfig.ageTitle,
                  value: userAge,
                  onDecrement: onDecrementAge,
                  onIncrement: onIncrementAge,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: NumberSelector(
                  title: BMIConfig.weightTitle,
                  value: userWeight,
                  onDecrement: onDecrementWeight,
                  onIncrement: onIncrementWeight,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(BMIPadding.medium),
          child: SizedBox(
            height: BMIConfig.actionButtonHeight,
            width: double.infinity,
            child: ElevatedButton(
              style: Styles.elevatedButton,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Result(height: selectedHeight, weight: userWeight),
                  ),
                );
              },
              child: Text(
                BMIConfig.calculateTextButton,
                style: Styles.actionButtonText,
              ),
            ),
          ),
        ),
        Spacer(),
      ],
    );
  }
}
