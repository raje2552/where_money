import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/business_entity.dart';
import '../pages/business_entity_detail_page.dart';

class BusinessEntityCard extends StatelessWidget {
  final BusinessEntity entity;
  final String currencySymbol;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  const BusinessEntityCard({
    super.key,
    required this.entity,
    required this.currencySymbol,
    required this.onDelete,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spaceMd),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryNavy.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    ),
                    child: const Icon(Icons.business, color: AppTheme.primaryNavy),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entity.name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppTheme.spaceXs),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),

                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: AppTheme.errorCrimson, size: 20),
                    onPressed: onDelete,
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.spaceMd),
              Container(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('monthly_revenue'.tr, style: const TextStyle(color: Colors.grey, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: AppTheme.spaceXs),
                          Text('${entity.monthlyRevenue.toStringAsFixed(0)} $currencySymbol', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text('+${entity.revenueGrowth}%', style: const TextStyle(color: AppTheme.successForest, fontSize: 10), maxLines: 1, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('net_profit'.tr, style: const TextStyle(color: Colors.grey, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: AppTheme.spaceXs),
                          Text('${entity.netProfit.toStringAsFixed(0)} $currencySymbol', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text('${'net_margin'.tr} ${entity.profitMargin.toInt()}%', style: TextStyle(color: Colors.grey.shade600, fontSize: 10), maxLines: 1, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('liquidity'.tr, style: const TextStyle(color: Colors.grey, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: AppTheme.spaceXs),
                          Text('${entity.bankLiquidity.toStringAsFixed(0)} $currencySymbol', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.primaryNavy), maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text(entity.bankName, style: TextStyle(color: Colors.grey.shade600, fontSize: 10), maxLines: 1, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.spaceSm),

              const SizedBox(height: AppTheme.spaceMd),
              ElevatedButton(
                onPressed: onTap ?? () {
                  Get.to(() => BusinessEntityDetailPage(entity: entity, currencySymbol: currencySymbol));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryNavy,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(42),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(entity.actionText),
                    const SizedBox(width: AppTheme.spaceSm),
                    const Icon(Icons.arrow_back, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
