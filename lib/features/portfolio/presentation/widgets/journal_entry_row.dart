import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class JournalEntryRow extends StatelessWidget {
  final String title;
  final String amount;
  final bool isPositive;
  final IconData icon;
  final Color color;

  const JournalEntryRow({
    super.key,
    required this.title,
    required this.amount,
    required this.isPositive,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: AppTheme.spaceSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                maxLines: 2,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              amount,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: isPositive ? AppTheme.successForest : AppTheme.errorCrimson,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
