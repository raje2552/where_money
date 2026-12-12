import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/financial_row_tile.dart';
import '../controllers/transactions_controller.dart';

class TransactionsPage extends GetView<TransactionsController> {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRtl = Get.locale?.languageCode == 'ar';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('العمليات'),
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

          final items = controller.filteredTransactions;
          final currSym = controller.activeCurrencySymbol.value;

          return Column(
            children: [
              // Search Bar & Filter
              Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  children: [
                    TextField(
                      onChanged: (val) => controller.updateSearchQuery(val),
                      decoration: InputDecoration(
                        hintText:
                            'البحث برقم العملية، اسم العميل، أو البائع...',
                        hintStyle: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                        suffixIcon: IconButton(
                          icon: const Icon(
                            Icons.tune,
                            size: 18,
                            color: AppTheme.secondaryTeal,
                          ),
                          onPressed: () {},
                        ),
                        filled: true,
                        fillColor: theme.colorScheme.surfaceContainerLow,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: AppTheme.spaceMd,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppTheme.radiusMd,
                          ),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceSm),
                  ],
                ),
              ),

              // Transactions List grouped by date using FinancialRowTile Custom Widget
              Expanded(
                child: items.isEmpty
                    ? const Center(child: Text('لا توجد عمليات'))
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppTheme.spaceMd,
                        ),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final showDateHeader =
                              index == 0 ||
                              items[index - 1].dateStr != item.dateStr;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showDateHeader) ...[
                                if (index > 0)
                                  const SizedBox(height: AppTheme.spaceMd),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppTheme.spaceSm,
                                    top: AppTheme.spaceXs,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 4,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          color: AppTheme.secondaryTeal,
                                          borderRadius: BorderRadius.circular(2),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        item.dateStr,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                          color: AppTheme.primaryNavy,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              FinancialRowTile(
                                item: item,
                                currencySymbol: currSym,
                              ),
                              const SizedBox(height: AppTheme.spaceSm),
                            ],
                          );
                        },
                      ),
              ),

              // Footer info
              Container(
                padding: const EdgeInsets.symmetric(vertical: AppTheme.spaceSm),
                alignment: Alignment.center,
                child: Text(
                  'تم تحميل كافة عمليات الشهر الحالي بنجاح',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                ),
              ),
            ],
          );
        }),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
      ),
    );
  }
}
