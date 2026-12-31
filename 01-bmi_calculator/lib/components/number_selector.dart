import 'package:flutter/widgets.dart';
import 'package:imc_calculator/core/colors.dart';
import 'package:imc_calculator/core/sizes/fonts.dart';
import 'package:imc_calculator/core/sizes/icons.dart';
import 'package:imc_calculator/core/sizes/padding.dart';
import 'package:imc_calculator/core/sizes/radius.dart';
import 'package:imc_calculator/core/styles.dart';
import 'package:material_ui/material_ui.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final int value;
  final Function() onIncrement;
  final Function() onDecrement;

  const new({
    super.key,
    required this.title,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: BMIColors.backgroundComponent,
        borderRadius: BorderRadius.circular(BMIRadius.small),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top:BMIPadding.small, right: BMIPadding.small, bottom: BMIPadding.xsLarge, left: BMIPadding.small),
        child: Column(
          children: [
            Text(widget.title, style: Styles.bodyText),
            Text(
              "${widget.value}",
              style: TextStyle(
                color: BMIColors.bodyColor,
                fontSize: BMIFontSize.xsLarge,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: null,
                  onPressed: widget.onDecrement,
                  shape: CircleBorder(),
                  backgroundColor: BMIColors.backgroundComponent,
                  child: Icon(
                    Icons.remove,
                    size: BMIIconSize.xsSmall,
                    color: BMIColors.background,
                  ),
                ),
                SizedBox(width: 24),
                FloatingActionButton(
                  heroTag: null,
                  onPressed: widget.onIncrement,
                  shape: CircleBorder(),
                  backgroundColor: BMIColors.backgroundComponent,
                  child: Icon(Icons.add, size: BMIIconSize.xsSmall, color: BMIColors.background),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
