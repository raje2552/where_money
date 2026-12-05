import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/currency_selector_pill.dart';
import '../../../portfolio/presentation/widgets/filter_chip_sales.dart';
import '../controllers/customers_controller.dart';
import '../widgets/customer_card_widget.dart';

class CustomersPage extends GetView<CustomersController> {
  const CustomersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRtl = Get.locale?.languageCode == 'ar';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('إدارة العملاء', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold) , textAlign: TextAlign.end,),
            ],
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

          final customersList = controller.filteredCustomers;
          const currSym = 'ر.س';


          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(AppTheme.spaceMd),
                  children: [
                    // Receivables Hero Summary Card
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primaryNavy, Color(0xFF1E3A66)],
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                        ),
                        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryNavy.withValues(alpha: 0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(AppTheme.spaceMd),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.people_outline, color: AppTheme.secondaryTeal, size: 20),
                              SizedBox(width: 8),
                              Text('إجمالي الذمم', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                            ],
                          ),
                          const SizedBox(height: AppTheme.spaceMd),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(currSym, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceLg),

                    // Search TextField
                    TextField(
                      onChanged: (val) => controller.updateSearchQuery(val),
                      decoration: InputDecoration(
                        hintText: 'البحث باسم العميل، المنشأة، أو الجوال...',
                        hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        filled: true,
                        fillColor: theme.colorScheme.surfaceContainerLow,
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd), borderSide: BorderSide.none),
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceSm),

                    // Filter Chips Row
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChipSales(
                            index: 0,
                            label: 'الكل (${controller.customers.length})',
                            isSelected: controller.selectedFilterTab.value == 0,
                            onTap: () => controller.changeFilterTab(0),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          FilterChipSales(
                            index: 1,
                            label: 'عليهم مستحقات (ذمم)',
                            isSelected: controller.selectedFilterTab.value == 1,
                            onTap: () => controller.changeFilterTab(1),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          FilterChipSales(
                            index: 2,
                            label: 'سديدون (0.00 ر.س)',
                            isSelected: controller.selectedFilterTab.value == 2,
                            onTap: () => controller.changeFilterTab(2),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          FilterChipSales(
                            index: 3,
                            label: 'كبار العملاء (VIP)',
                            isSelected: controller.selectedFilterTab.value == 3,
                            onTap: () => controller.changeFilterTab(3),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceLg),

                    // Customers Cards List
                    if (customersList.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(child: Text('لا يوجد عملاء مطابقون للبحث')),
                      )
                    else
                      ...customersList.map((customer) {
                        return CustomerCardWidget(customer: customer, currencySymbol: currSym);
                      }),
                  ],
                ),
              ),
            ],
          );
        }),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Get.snackbar('إضافة عميل', 'جاري فتح شاشة تسجيل عميل جديد');
          },
          backgroundColor: AppTheme.secondaryTeal,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.person_add),
          label: const Text('عميل جديد', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 2),
      ),
    );
  }
}
