import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class PeriodFilterItem extends StatelessWidget {
  final String labelKey;
  final String periodValue;
  final bool isSelected;
  final VoidCallback onTap;

  const PeriodFilterItem({
    super.key,
    required this.labelKey,
    required this.periodValue,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.secondaryTeal : Colors.transparent,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            border: Border.all(color: AppTheme.secondaryTeal, width: 1),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          child: Text(
            labelKey,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
