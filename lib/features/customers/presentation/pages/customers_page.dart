import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_filter_chip.dart';
import '../../../../core/widgets/currency_selector_pill.dart';
import '../controllers/customers_controller.dart';
import '../widgets/customer_card_widget.dart';
import 'add_customer_page.dart';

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('إدارة العملاء', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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

                    // Search TextField
                    TextField(
                      onChanged: (val) => controller.updateSearchQuery(val),
                      decoration: InputDecoration(
                        hintText: 'البحث باسم الجهة، المورد، العميل أو الجوال...',
                        hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        filled: true,
                        fillColor: theme.colorScheme.surfaceContainerLow,
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd), borderSide: BorderSide.none),
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceSm),

                    // Filter Chips Row using AppFilterChip Custom Widget from Core
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          AppFilterChip(
                            index: 0,
                            label: 'الكل (${controller.customers.length})',
                            isSelected: controller.selectedFilterTab.value == 0,
                            onTap: () => controller.changeFilterTab(0),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          AppFilterChip(
                            index: 1,
                            label: 'العملاء',
                            isSelected: controller.selectedFilterTab.value == 1,
                            onTap: () => controller.changeFilterTab(1),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          AppFilterChip(
                            index: 2,
                            label: 'الموردين',
                            isSelected: controller.selectedFilterTab.value == 2,
                            onTap: () => controller.changeFilterTab(2),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          AppFilterChip(
                            index: 3,
                            label: 'المستوردين',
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
                        child: Center(child: Text('لا توجد نتائج مطابقة للبحث')),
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
          onPressed: () => Get.to(() => const AddCustomerPage()),
          backgroundColor: AppTheme.secondaryTeal,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.person_add),
          label: const Text('إضافة عميل', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 2),
      ),
    );
  }
}
