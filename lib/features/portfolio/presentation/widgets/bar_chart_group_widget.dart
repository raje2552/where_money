import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class BarChartGroupWidget extends StatelessWidget {
  final String weekLabel;
  final double outVal;
  final double inVal;

  const BarChartGroupWidget({
    super.key,
    required this.weekLabel,
    required this.outVal,
    required this.inVal,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 12,
              height: outVal,
              decoration: BoxDecoration(
                color: AppTheme.errorCrimson,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 4),
            Container(
              width: 12,
              height: inVal,
              decoration: BoxDecoration(
                color: AppTheme.successForest,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          weekLabel,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}
