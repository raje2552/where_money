import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../transactions/presentation/pages/add_transaction_page.dart';
import '../../domain/entities/business_entity.dart';
import '../../domain/entities/supplier_invoice.dart';
import '../widgets/filter_chip_sales.dart';

class PurchasesLedgerPage extends StatefulWidget {
  final BusinessEntity? entity;

  const PurchasesLedgerPage({super.key, this.entity});

  @override
  State<PurchasesLedgerPage> createState() => _PurchasesLedgerPageState();
}

class _PurchasesLedgerPageState extends State<PurchasesLedgerPage> {
  int _selectedFilter = 0; // 0: الكل, 1: التوريد الآجلة, 2: المدفوعة, 3: المعلقة

  final List<SupplierInvoice> _mockSupplierInvoices = const [
    SupplierInvoice(
      title: 'توريد حديد تسليح سابك (قيد #412)',
      party: 'مؤسسة الفنار للتجارة والتوزيع',
      date: 'أمس — 03:45 م',
      amount: 18400.00,
      status: 'مستحق خلال أسبوع',
      statusColor: AppTheme.errorCrimson,
      invoiceNo: 'SUP-88210',
    ),
    SupplierInvoice(
      title: 'شراء مواد بناء ومواد أسمنتية',
      party: 'شركة مواد التشييد السعودية',
      date: '18 فبراير 2025',
      amount: 21350.00,
      status: 'مستحق قريب',
      statusColor: Colors.amber,
      invoiceNo: 'SUP-88211',
    ),
    SupplierInvoice(
      title: 'توريد ألبان وعصائر طازجة (دفعة أسبوعية)',
      party: 'مؤسسة المراعي للتوزيع',
      date: '15 فبراير 2025',
      amount: 2350.00,
      status: 'مستحق خلال 14 يوماً',
      statusColor: Colors.amber,
      invoiceNo: 'SUP-88212',
    ),
    SupplierInvoice(
      title: 'شراء مضخة خرسانة مستعملة (أصل رأسمالي)',
      party: 'شركة المعدات الثقيلة',
      date: '10 فبراير 2025',
      amount: 26000.00,
      status: 'مدفوع بشيك',
      statusColor: AppTheme.successForest,
      invoiceNo: 'SUP-88213',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isRtl = Get.locale?.languageCode == 'ar';
    final entityName = widget.entity?.name ?? 'شركة آفاق للمقاولات والتوريدات';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('دفتر المشتريات والموردين', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('$entityName • 3 فواتير مستحقة', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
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
            // Purchases Hero Summary Card (Navy)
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
                      const Row(
                        children: [
                          Icon(Icons.local_shipping_outlined, color: AppTheme.secondaryTeal, size: 20),
                          SizedBox(width: 8),
                          Text('إجمالي دفتر المشتريات والموردين', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.errorCrimson.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: const Text('المستحقات للغير (علينا)', style: TextStyle(color: AppTheme.errorCrimson, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '42,100.00',
                        style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Inter'),
                      ),
                      SizedBox(width: AppTheme.spaceSm),
                      Text('ر.س', style: TextStyle(color: Colors.white70, fontSize: 15)),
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
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('المبالغ المدفوعة للموردين', style: TextStyle(color: Colors.white70, fontSize: 11)),
                              SizedBox(height: 4),
                              Text('120,400.00 ر.س', style: TextStyle(color: AppTheme.successForest, fontSize: 14, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 36, color: Colors.white24),
                        const SizedBox(width: AppTheme.spaceMd),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('المستحقات المتبقية (آجل)', style: TextStyle(color: Colors.white70, fontSize: 11)),
                              SizedBox(height: 4),
                              Text('42,100.00 ر.س', style: TextStyle(color: AppTheme.errorCrimson, fontSize: 14, fontWeight: FontWeight.bold)),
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

            // Filter Chips Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChipSales(
                    index: 0,
                    label: 'الكل (6)',
                    isSelected: _selectedFilter == 0,
                    onTap: () => setState(() => _selectedFilter = 0),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),
                  FilterChipSales(
                    index: 1,
                    label: 'فواتير التوريد الآجلة',
                    isSelected: _selectedFilter == 1,
                    onTap: () => setState(() => _selectedFilter = 1),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),
                  FilterChipSales(
                    index: 2,
                    label: 'المدفوعة',
                    isSelected: _selectedFilter == 2,
                    onTap: () => setState(() => _selectedFilter = 2),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),
                  FilterChipSales(
                    index: 3,
                    label: 'المعلقة',
                    isSelected: _selectedFilter == 3,
                    onTap: () => setState(() => _selectedFilter = 3),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Supplier Invoices Section Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.receipt_long, color: AppTheme.primaryNavy, size: 20),
                    const SizedBox(width: AppTheme.spaceSm),
                    const Text('قائمة فواتير التوريد والمشتريات', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spaceMd),

            // Invoices List using SupplierInvoice Entity
            ..._mockSupplierInvoices.map((invoice) {
              return Card(
                margin: const EdgeInsets.only(bottom: AppTheme.spaceSm),
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spaceMd),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: invoice.statusColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: Icon(Icons.local_shipping_outlined, color: invoice.statusColor, size: 22),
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
                                    invoice.title,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '-${invoice.amount.toStringAsFixed(2)} ر.س',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.errorCrimson),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${invoice.party} • ${invoice.date}', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: invoice.statusColor.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(invoice.status, style: TextStyle(color: invoice.statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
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
            }),
            const SizedBox(height: AppTheme.spaceLg),

            // Action Buttons
            ElevatedButton.icon(
              onPressed: () {
                Get.to(() => const AddTransactionPage());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryNavy,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
              ),
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('تسجيل فاتورة شراء / توريد جديدة', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            OutlinedButton.icon(
              onPressed: () {
                Get.snackbar('تصدير', 'تم تصدير دفتر المشتريات والموردين بصيغة PDF بنجاح');
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSm)),
              ),
              icon: const Icon(Icons.picture_as_pdf, size: 16),
              label: const Text('تصدير دفتر المشتريات PDF'),
            ),
            const SizedBox(height: 20),
          ],
        ),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      ),
    );
  }
}
