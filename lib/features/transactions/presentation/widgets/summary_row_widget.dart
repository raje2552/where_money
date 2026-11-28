import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class SummaryRowWidget extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const SummaryRowWidget({
    super.key,
    required this.label,
    required this.value,
    required this.isBold,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 14 : 12,
            color: isBold ? AppTheme.primaryNavy : Colors.grey.shade700,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: isBold ? 15 : 13,
            color: isBold ? AppTheme.primaryNavy : null,
          ),
        ),
      ],
    );
  }
}
