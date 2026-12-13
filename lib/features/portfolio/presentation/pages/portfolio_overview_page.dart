import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/currency_selector_pill.dart';
import '../controllers/portfolio_controller.dart';
import '../widgets/business_entity_card.dart';
import '../widgets/revenue_comparison_chart_widget.dart';
import '../widgets/spending_overview_widget.dart';
import 'business_entity_setup_page.dart';

class PortfolioOverviewPage extends GetView<PortfolioController> {
  const PortfolioOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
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
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0),
              child: CurrencySelectorPill(),
            ),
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

              // Revenue Comparison Line Chart Card (Current week vs previous week matching user image)
              RevenueComparisonChartWidget(
                currencySymbol: currSym,
              ),
              const SizedBox(height: AppTheme.spaceLg),

              // Spending Overview & Monthly Budget Custom Widget Section
              SpendingOverviewWidget(
                entities: controller.businessEntities,
                totalRevenue: summary.totalRevenue,
                currencySymbol: currSym,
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
              const SizedBox(height: AppTheme.spaceLg),
            ],
          );
        }),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      ),
    );
  }
}
