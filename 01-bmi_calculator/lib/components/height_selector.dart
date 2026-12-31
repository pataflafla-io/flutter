import 'package:imc_calculator/core/colors.dart';
import 'package:imc_calculator/core/config.dart';
import 'package:imc_calculator/core/sizes/fonts.dart';
import 'package:imc_calculator/core/sizes/padding.dart';
import 'package:imc_calculator/core/sizes/radius.dart';
import 'package:imc_calculator/core/styles.dart';
import 'package:material_ui/material_ui.dart';

class HeightSelector extends StatefulWidget {
  final int minHeight;
  final int maxHeight;
  final double selectedHeight;
  final Function(double) onChangeHeight;

  const new({
    super.key,
    required this.minHeight,
    required this.maxHeight,
    required this.selectedHeight,
    required this.onChangeHeight,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: BMIPadding.small,
        right: BMIPadding.small,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: BMIColors.backgroundComponent,
          borderRadius: BorderRadius.circular(BMIRadius.medium),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: BMIPadding.medium),
              child: Text(BMIConfig.heightTitle, style: Styles.bodyText),
            ),
            Text(
              "${widget.selectedHeight.toStringAsFixed(0)} ${BMIConfig.heightUnit}",
              style: TextStyle(
                color: BMIColors.bodyColor,
                fontSize: BMIFontSize.xsLarge,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              value: widget.selectedHeight,
              onChanged: (newHeight) {
                widget.onChangeHeight(newHeight);
              },
              min: widget.minHeight.toDouble(),
              max: widget.maxHeight.toDouble(),
              divisions: widget.maxHeight - widget.minHeight,
              activeColor: BMIColors.backgroundComponentSelected,
            ),
          ],
        ),
      ),
    );
  }
}
