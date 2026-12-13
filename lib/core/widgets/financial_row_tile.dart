import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/transactions/domain/entities/transaction_item.dart';
import '../pages/transaction_detail_page.dart';
import '../theme/app_theme.dart';

class FinancialRowTile extends StatelessWidget {
  final TransactionItem? item;
  final String? title;
  final String? subtitle;
  final double? amount;
  final bool? isPositive;
  final IconData? iconData;
  final Color? iconColor;
  final String? badgeText;
  final String currencySymbol;
  final VoidCallback? onTap;

  const FinancialRowTile({
    super.key,
    this.item,
    this.title,
    this.subtitle,
    this.amount,
    this.isPositive,
    this.iconData,
    this.iconColor,
    this.badgeText,
    this.currencySymbol = 'ر.س',
    this.onTap,
  });

  void _navigateToDetail() {
    if (onTap != null) {
      onTap!();
      return;
    }

    final displayTitle = item?.title ?? title ?? 'معاملة مالية';
    final displaySubtitle = item != null ? '• ${item!.timeStr}' : (subtitle ?? '');
    final displayAmount = item?.amount ?? amount ?? 0.0;
    final positive = item?.isPositive ?? isPositive ?? true;
    final badge = item?.badgeText ?? badgeText;

    final targetTransaction = item ??
        TransactionItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          transactionNo: 'TRX-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
          title: displayTitle,
          subtitle: displaySubtitle,
          amount: displayAmount,
          timeStr: '11:20 ص',
          category: positive ? 'POS' : 'Supplier',
          badgeText: badge ?? (positive ? 'ZATCA 2' : 'نقدي'),
          isPositive: positive,
          customerName: subtitle ?? 'فهد الشمري (مؤسسة الأفق)',
          customerPhone: '+966 50 123 4567',
          previousPurchases: '${(displayAmount * 1.5).toStringAsFixed(2)} ر.س',
          accountBalance: '0.00 ر.س',
          paymentMethod: positive ? 'بنك الراجحي التجاري' : 'آجل / ذمم',
          cardRef: 'REF-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
          bankAccount: 'الصندوق الرئيسي للمنشأة',
          estimatedProfit: positive ? '+${(displayAmount * 0.25).toStringAsFixed(2)} ر.س (25%)' : '0.00 ر.س',
          subtotal: displayAmount / 1.15,
          vat: displayAmount - (displayAmount / 1.15),
          itemsList: [
            {
              'name': displayTitle,
              'qty': 1,
              'unitPrice': displayAmount,
              'total': displayAmount,
              'cost': displayAmount * 0.75,
              'profit': displayAmount * 0.25,
            },
          ],
        );

    Get.to(() => TransactionDetailPage(transaction: targetTransaction));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Resolve properties from TransactionItem if provided, else use direct params
    final displayTitle = item?.title ?? title ?? '';
    final String? displaySubtitle;
    if (item != null) {
      displaySubtitle = '• ${item!.timeStr}';
    }else{
      displaySubtitle = '';
    }

    final displayAmount = item?.amount ?? amount ?? 0.0;
    final positive = item?.isPositive ?? isPositive ?? true;

    IconData finalIcon;
    Color finalColor;

    if (item != null) {
      switch (item!.category) {
        case 'POS':
        case 'Ecommerce':
          finalIcon = Icons.point_of_sale;
          finalColor = AppTheme.secondaryTeal;
          break;
        case 'Customer':
          finalIcon = Icons.person;
          finalColor = AppTheme.primaryNavy;
          break;
        case 'Bill':
        case 'Expense':
          finalIcon = Icons.bolt;
          finalColor = Colors.indigo;
          break;
        case 'Supplier':
          finalIcon = Icons.local_shipping;
          finalColor = Colors.blueGrey;
          break;
        default:
          finalIcon = Icons.swap_horiz;
          finalColor = AppTheme.secondaryTeal;
      }
    } else {
      finalIcon = iconData ?? Icons.receipt_long;
      finalColor = iconColor ?? (positive ? AppTheme.secondaryTeal : AppTheme.errorCrimson);
    }

    final iconBg = finalColor.withValues(alpha: 0.12);

    return InkWell(
      onTap: _navigateToDetail,
      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppTheme.spaceSm),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4)),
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
              child: Icon(finalIcon, color: finalColor, size: 22),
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
                          displayTitle,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${positive ? '+' : '-'}${displayAmount.toStringAsFixed(2)} $currencySymbol',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: positive ? AppTheme.successForest : AppTheme.errorCrimson,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          displaySubtitle,
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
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
