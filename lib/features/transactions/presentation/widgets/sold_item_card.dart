import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class SoldItemCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const SoldItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = item['name'] ?? '';
    final qty = item['qty'] ?? 1;
    final unitPrice = (item['unitPrice'] as num?)?.toDouble() ?? 0.0;
    final total = (item['total'] as num?)?.toDouble() ?? 0.0;
    final profit = (item['profit'] as num?)?.toDouble() ?? 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spaceSm),
      padding: const EdgeInsets.all(AppTheme.spaceSm),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${total.toStringAsFixed(2)} ر.س',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$qty وحدة × ${unitPrice.toStringAsFixed(2)} ر.س',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
              ),
              Text(
                'ربح الصنف: +${profit.toStringAsFixed(2)} ر.س',
                style: const TextStyle(color: AppTheme.successForest, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
