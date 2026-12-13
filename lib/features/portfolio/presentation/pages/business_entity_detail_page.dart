import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../transactions/presentation/bindings/transactions_binding.dart';
import '../../../transactions/presentation/pages/transactions_page.dart';
import '../../domain/entities/business_entity.dart';
import '../widgets/accounting_ledger_tile.dart';
import '../widgets/income_expenses_cards_widget.dart';
import '../widgets/journal_entry_row.dart';
import '../widgets/linked_customers_horizontal_list.dart';
import '../widgets/revenue_comparison_chart_widget.dart';
import 'assets_ledger_page.dart';
import 'purchases_ledger_page.dart';
import 'sales_ledger_page.dart';

class BusinessEntityDetailPage extends StatelessWidget {
  final BusinessEntity entity;
  final String currencySymbol;

  const BusinessEntityDetailPage({
    super.key,
    required this.entity,
    required this.currencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Get.locale?.languageCode == 'ar';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Expanded(
                child: Text(
                  entity.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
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
        body: ListView(
          padding: const EdgeInsets.all(AppTheme.spaceMd),
          children: [
            const SizedBox(height: AppTheme.spaceSm),

            // Interactive Revenue Comparison Chart Widget
            RevenueComparisonChartWidget(
              baseRevenue: entity.monthlyRevenue,
              currencySymbol: currencySymbol,
            ),
            const SizedBox(height: AppTheme.spaceLg),


            // Total Income & Total Expenses Side-by-Side Summary Cards (Matching user photo)
            IncomeExpensesCardsWidget(
              totalIncome: entity.monthlyRevenue,
              totalExpenses: entity.monthlyRevenue - entity.netProfit,
              currencySymbol: currencySymbol,
            ),
            const SizedBox(height: AppTheme.spaceLg),



            // Linked Customers / Contacts Horizontal Story-Style Row Custom Widget
            const LinkedCustomersHorizontalList(),
            const SizedBox(height: AppTheme.spaceLg),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.menu_book,
                              color: AppTheme.primaryNavy,
                              size: 20,
                            ),
                            SizedBox(width: AppTheme.spaceSm),
                            Text(
                              'الدفاتر والسجلات المحاسبية',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    AccountingLedgerTile(
                      icon: Icons.description_outlined,
                      title: 'دفتر المبيعات والمستخلصات',
                      isRed: false,
                      onTap: () {
                        Get.to(() => SalesLedgerPage(entity: entity));
                      },
                    ),
                    const Divider(height: 20),
                    AccountingLedgerTile(
                      icon: Icons.local_shipping_outlined,
                      title: 'دفتر المشتريات والموردين',
                      isRed: true,
                      onTap: () {
                        Get.to(() => PurchasesLedgerPage(entity: entity));
                      },
                    ),
                    const Divider(height: 20),
                    AccountingLedgerTile(
                      icon: Icons.inventory_2_outlined,
                      title: 'سجل الأصول والمخزون والمعدات',
                      isRed: false,
                      onTap: () {
                        Get.to(() => AssetsLedgerPage(entity: entity));
                      },
                    ),
                    const Divider(height: 20),
                    AccountingLedgerTile(
                      icon: Icons.people_outline,
                      title: 'سجل العملاء والذمم المدينة',
                      isRed: false,
                      isGreen: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Recent Journal Entries Section using JournalEntryRow Custom Widget
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.receipt_long,
                              color: AppTheme.primaryNavy,
                              size: 20,
                            ),
                            SizedBox(width: AppTheme.spaceSm),
                            Text(
                              'آخر القيود والعمليات اليومية',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () {
                            Get.to(
                              () => const TransactionsPage(),
                              binding: TransactionsBinding(),
                            );
                          },
                          child: const Text(
                            'عرض الكل (38)',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceSm),
                    JournalEntryRow(
                      title: 'صرف مستخلص برج الياسمين (دفعة أولى)',
                      amount: '+48,500 $currencySymbol',
                      isPositive: true,
                      icon: Icons.arrow_downward,
                      color: AppTheme.successForest,
                    ),
                    const Divider(height: 16),
                    JournalEntryRow(
                      title: 'توريد حديد تسليح سابك (قيد #412)',
                      amount: '-18,400 $currencySymbol',
                      isPositive: false,
                      icon: Icons.arrow_upward,
                      color: AppTheme.errorCrimson,
                    ),
                    const Divider(height: 16),
                    JournalEntryRow(
                      title: 'تغذية صندوق العهدة والمصروفات',
                      amount: '5,000 $currencySymbol',
                      isPositive: true,
                      icon: Icons.swap_horiz,
                      color: AppTheme.secondaryTeal,
                    ),
                    const Divider(height: 16),
                    JournalEntryRow(
                      title: 'شراء مضخة خرسانة مستعملة',
                      amount: '-26,000 $currencySymbol',
                      isPositive: false,
                      icon: Icons.precision_manufacturing,
                      color: AppTheme.errorCrimson,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      ),
    );
  }
}
