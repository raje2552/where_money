import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/transaction_item.dart';
import '../pages/transaction_detail_page.dart';

class TransactionCardWidget extends StatelessWidget {
  final TransactionItem item;
  final String currencySymbol;

  const TransactionCardWidget({
    super.key,
    required this.item,
    required this.currencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    IconData iconData;
    Color iconColor;
    Color iconBg;

    switch (item.category) {
      case 'POS':
      case 'Ecommerce':
        iconData = Icons.point_of_sale;
        iconColor = AppTheme.secondaryTeal;
        iconBg = AppTheme.secondaryTeal.withValues(alpha: 0.12);
        break;
      case 'Customer':
        iconData = Icons.person;
        iconColor = AppTheme.primaryNavy;
        iconBg = AppTheme.primaryNavy.withValues(alpha: 0.12);
        break;
      case 'Bill':
      case 'Expense':
        iconData = Icons.bolt;
        iconColor = Colors.indigo;
        iconBg = Colors.indigo.withValues(alpha: 0.12);
        break;
      case 'Supplier':
        iconData = Icons.local_shipping;
        iconColor = Colors.blueGrey;
        iconBg = Colors.blueGrey.withValues(alpha: 0.12);
        break;
      default:
        iconData = Icons.swap_horiz;
        iconColor = AppTheme.secondaryTeal;
        iconBg = AppTheme.secondaryTeal.withValues(alpha: 0.12);
    }

    return InkWell(
      onTap: () => Get.to(() => TransactionDetailPage(transaction: item)),
      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
        ),
        padding: const EdgeInsets.all(AppTheme.spaceMd),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Icon(iconData, color: iconColor, size: 22),
            ),
            const SizedBox(width: AppTheme.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${item.isPositive ? '+' : '-'}${item.amount.toStringAsFixed(2)} $currencySymbol',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: item.isPositive ? AppTheme.successForest : AppTheme.primaryNavy,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '• ${item.timeStr}',
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
