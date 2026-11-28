import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../controllers/portfolio_controller.dart';
import '../widgets/business_entity_card.dart';
import '../widgets/period_filter_item.dart';
import 'business_entity_setup_page.dart';

class PortfolioOverviewPage extends GetView<PortfolioController> {
  const PortfolioOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRtl = Get.locale?.languageCode == 'ar';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text('portfolio_overview'.tr),
          leading: IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () => Get.back(),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {},
            ),
          ],
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final summary = controller.portfolioSummary.value;
          if (summary == null) {
            return const Center(child: Text('No portfolio data available'));
          }

          final currSym = controller.activeCurrencySymbol.value;

          return ListView(
            padding: const EdgeInsets.all(AppTheme.spaceMd),
            children: [
              // Welcome Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppTheme.spaceXs),
                      Text(
                        summary.portfolioName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryNavy,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.spaceLg),

              // Consolidated Performance Hero Card
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.primaryNavy,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                ),
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.account_balance_wallet, color: AppTheme.secondaryTeal, size: 20),
                            const SizedBox(width: AppTheme.spaceSm),
                            Text(
                              'portfolio_overview'.tr,
                              style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    // Time filters using PeriodFilterItem Custom Widget
                    Container(
                      padding: const EdgeInsets.all(AppTheme.spaceXs),
                      decoration: BoxDecoration(
                        color: const Color(0xFF172B4D).withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                      child: Row(
                        children: [
                          PeriodFilterItem(
                            labelKey: 'today'.tr,
                            periodValue: 'اليوم',
                            isSelected: controller.selectedPeriod.value == 'اليوم',
                            onTap: () => controller.changePeriod('اليوم'),
                          ),
                          PeriodFilterItem(
                            labelKey: 'week'.tr,
                            periodValue: 'الأسبوع',
                            isSelected: controller.selectedPeriod.value == 'الأسبوع',
                            onTap: () => controller.changePeriod('الأسبوع'),
                          ),
                          PeriodFilterItem(
                            labelKey: 'month'.tr,
                            periodValue: 'هذا الشهر',
                            isSelected: controller.selectedPeriod.value == 'هذا الشهر',
                            onTap: () => controller.changePeriod('هذا الشهر'),
                          ),
                          PeriodFilterItem(
                            labelKey: 'quarter'.tr,
                            periodValue: 'الربع الحالي',
                            isSelected: controller.selectedPeriod.value == 'الربع الحالي',
                            onTap: () => controller.changePeriod('الربع الحالي'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceLg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'total_compound_revenue'.tr,
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spaceSm, vertical: AppTheme.spaceXs),
                          decoration: BoxDecoration(
                            color: AppTheme.successForest.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.trending_up, color: AppTheme.successForest, size: 14),
                              const SizedBox(width: AppTheme.spaceXs),
                              Text(
                                '+${summary.revenueGrowthPercentage}%',
                                style: const TextStyle(color: AppTheme.successForest, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceXs),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          summary.totalRevenue.toStringAsFixed(2),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(width: AppTheme.spaceSm),
                        Text(currSym, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    Container(
                      padding: const EdgeInsets.all(AppTheme.spaceMd),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.payments, color: AppTheme.secondaryTeal, size: 14),
                                    const SizedBox(width: AppTheme.spaceXs),
                                    Text('distributable_net_profit'.tr, style: const TextStyle(color: Colors.white70, fontSize: 11)),
                                  ],
                                ),
                                const SizedBox(height: AppTheme.spaceXs),
                                Text(
                                  '${summary.distributableProfit.toStringAsFixed(2)} $currSym',
                                  style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: AppTheme.spaceXs),
                                Text('${'net_margin'.tr} ${summary.profitMarginPercentage}%', style: const TextStyle(color: AppTheme.secondaryTeal, fontSize: 11)),
                              ],
                            ),
                          ),
                          Container(width: 1, height: 40, color: Colors.white24),
                          const SizedBox(width: AppTheme.spaceMd),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.account_balance, color: Colors.white70, size: 14),
                                    const SizedBox(width: AppTheme.spaceXs),
                                    Text('available_liquidity'.tr, style: const TextStyle(color: Colors.white70, fontSize: 11)),
                                  ],
                                ),
                                const SizedBox(height: AppTheme.spaceXs),
                                Text(
                                  '${summary.availableLiquidity.toStringAsFixed(2)} $currSym',
                                  style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: AppTheme.spaceXs),
                                Text('${summary.bankAccountsCount} ${'bank_accounts'.tr}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.spaceLg),

              // Portfolio Diversification Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.pie_chart, color: AppTheme.primaryNavy, size: 20),
                              const SizedBox(width: AppTheme.spaceSm),
                              Text('income_diversification'.tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTheme.spaceMd),
                      // Multi-color progress bar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        child: SizedBox(
                          height: 12,
                          child: Row(
                            children: controller.businessEntities.map((entity) {
                              Color color;
                              if (entity.diversificationPercentage == 45) {
                                color = AppTheme.primaryNavy;
                              } else if (entity.diversificationPercentage == 28) {
                                color = AppTheme.secondaryTeal;
                              } else if (entity.diversificationPercentage == 18) {
                                color = Colors.amber.shade700;
                              } else {
                                color = Colors.blue.shade300;
                              }
                              return Expanded(
                                flex: entity.diversificationPercentage.toInt(),
                                child: Container(color: color),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppTheme.spaceMd),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 3.2,
                          crossAxisSpacing: AppTheme.spaceSm,
                          mainAxisSpacing: AppTheme.spaceSm,
                        ),
                        itemCount: controller.businessEntities.length,
                        itemBuilder: (context, index) {
                          final entity = controller.businessEntities[index];
                          Color dotColor;
                          if (index == 0) {
                            dotColor = AppTheme.primaryNavy;
                          } else if (index == 1) {
                            dotColor = AppTheme.secondaryTeal;
                          } else if (index == 2) {
                            dotColor = Colors.amber.shade700;
                          } else {
                            dotColor = Colors.blue.shade300;
                          }

                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spaceSm, vertical: AppTheme.spaceSm),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(width: 10, height: 10, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
                                    const SizedBox(width: AppTheme.spaceSm),
                                    Text(entity.name.split(' ')[1], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                                  ],
                                ),
                                Text('${entity.diversificationPercentage.toInt()}%', style: TextStyle(fontWeight: FontWeight.bold, color: dotColor)),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spaceLg),

              // Independent Business Entities Section header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spaceSm),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              'independent_companies'.tr,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: Colors.black12,
                            child: Text('${controller.businessEntities.length}', style: const TextStyle(fontSize: 10)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppTheme.spaceSm),
                    InkWell(
                      onTap: () => Get.to(() => const BusinessEntitySetupPage()),
                      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryTeal,
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'add_company'.tr,
                              style: const TextStyle(color: AppTheme.lightSurface, fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.add, size: 14, color: AppTheme.lightSurface),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.spaceMd),

              // Companies List using BusinessEntityCard Custom Widget
              ...controller.businessEntities.map((entity) {
                return BusinessEntityCard(
                  entity: entity,
                  currencySymbol: currSym,
                  onDelete: () {
                    Get.defaultDialog(
                      title: 'حذف المنشأة',
                      content: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          'هل أنت متأكد من حذف "${entity.name}" من المحفظة الاستثمارية؟',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                      textConfirm: 'تأكيد الحذف',
                      textCancel: 'إلغاء',
                      confirmTextColor: Colors.white,
                      buttonColor: AppTheme.errorCrimson,
                      onConfirm: () {
                        Get.back();
                        controller.deleteEntity(entity.id);
                      },
                    );
                  },
                );
              }),

              // Governance Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.swap_horiz, color: AppTheme.secondaryTeal),
                          const SizedBox(width: AppTheme.spaceSm),
                          Text('governance_section'.tr, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.shield_outlined, color: AppTheme.secondaryTeal, size: 20),
                            const SizedBox(width: AppTheme.spaceSm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('strict_isolation'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  const SizedBox(height: AppTheme.spaceXs),
                                  const Text(
                                    'تتم المناقلات النقدية كـ "قيد تمويل داخلي بين ذمم شقيقة" معزولة ضريبياً لمنع احتساب مبيعات وهمية أو خلط الالتزامات بين السجلات.',
                                    style: TextStyle(fontSize: 11, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spaceLg),
            ],
          );
        }),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      ),
    );
  }
}
