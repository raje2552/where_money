import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/business_entity.dart';

class SpendingOverviewWidget extends StatelessWidget {
  final List<BusinessEntity> entities;
  final double totalRevenue;
  final String currencySymbol;

  const SpendingOverviewWidget({
    super.key,
    required this.entities,
    required this.totalRevenue,
    required this.currencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.blue.shade700,
      AppTheme.secondaryTeal,
      Colors.amber.shade700,
      AppTheme.errorCrimson,
      Colors.grey.shade400,
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Title & Amount
            Text(
              'income_diversification'.tr,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppTheme.spaceMd),

            // Segmented Rounded Progress Bar with Spacing
            SizedBox(
              height: 16,
              child: Row(
                children: List.generate(entities.length, (index) {
                  final entity = entities[index];
                  final flexVal = entity.diversificationPercentage.toInt();
                  final color = colors[index % colors.length];

                  return Expanded(
                    flex: flexVal,
                    child: Container(
                      margin: EdgeInsets.only(left: index < entities.length - 1 ? 4 : 0),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: AppTheme.spaceMd),

            // Legend Items Wrap (Horizontal Dots & Labels)
            Wrap(
              spacing: 16,
              runSpacing: 10,
              children: List.generate(entities.length, (index) {
                final entity = entities[index];
                final color = colors[index % colors.length];

                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      entity.name,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.grey.shade800),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
