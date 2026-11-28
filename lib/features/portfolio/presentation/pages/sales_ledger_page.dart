import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../transactions/presentation/pages/add_transaction_page.dart';
import '../../domain/entities/business_entity.dart';

class SalesLedgerPage extends StatefulWidget {
  final BusinessEntity? entity;

  const SalesLedgerPage({super.key, this.entity});

  @override
  State<SalesLedgerPage> createState() => _SalesLedgerPageState();
}

class _SalesLedgerPageState extends State<SalesLedgerPage> {
  int _selectedFilter = 0; // 0: الكل, 1: الجارية, 2: المعتمدة, 3: المحصّلة

  final List<Map<String, dynamic>> _mockSalesInvoices = const [
    {
      'title': 'مستخلص مشروع برج الياسمين (دفعة 3)',
      'party': 'شركة التعمير القابضة',
      'date': 'اليوم — 11:20 ص',
      'amount': 48500.00,
      'status': 'مقبوض',
      'statusColor': AppTheme.successForest,
      'invoiceNo': 'INV-99218',
    },
    {
      'title': 'مستخلص مشروع مستشفى الحياة (دفعة 1)',
      'party': 'وزارة الصحة / المقاول الرئيسي',
      'date': 'أمس — 03:45 م',
      'amount': 26625.00,
      'status': 'تحت المتابعة',
      'statusColor': Colors.amber,
      'invoiceNo': 'INV-99219',
    },
    {
      'title': 'توريد خرسانة جاهزة - حي الياسمين',
      'party': 'مؤسسة الأفق للتجارة',
      'date': '24 فبراير 2025',
      'amount': 18200.00,
      'status': 'مكتمل',
      'statusColor': AppTheme.secondaryTeal,
      'invoiceNo': 'INV-99220',
    },
    {
      'title': 'عقد صيانة تشغيلية سنوي',
      'party': 'مجموعة السريع التجارية',
      'date': '20 فبراير 2025',
      'amount': 18500.00,
      'status': 'مكتمل',
      'statusColor': AppTheme.secondaryTeal,
      'invoiceNo': 'INV-99221',
    },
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
              const Text('دفتر المبيعات والمستخلصات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('$entityName • 8 مستخلصات نشطة', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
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
            // Sales Hero Summary Card (Navy)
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
                          Icon(Icons.description_outlined, color: AppTheme.secondaryTeal, size: 20),
                          SizedBox(width: 8),
                          Text('إجمالي دفتر المبيعات والمستخلصات', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryTeal.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: const Text('8 مستخلصات', style: TextStyle(color: AppTheme.secondaryTeal, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '111,825.00',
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
                              Text('المبالغ المحصلة فعلياً', style: TextStyle(color: Colors.white70, fontSize: 11)),
                              SizedBox(height: 4),
                              Text('85,200.00 ر.س', style: TextStyle(color: AppTheme.successForest, fontSize: 14, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 36, color: Colors.white24),
                        const SizedBox(width: AppTheme.spaceMd),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('المستحقات القائمة (تحت المتابعة)', style: TextStyle(color: Colors.white70, fontSize: 11)),
                              SizedBox(height: 4),
                              Text('26,625.00 ر.س', style: TextStyle(color: Colors.amber, fontSize: 14, fontWeight: FontWeight.bold)),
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
                  _buildFilterChip(0, 'الكل (8)'),
                  const SizedBox(width: AppTheme.spaceSm),
                  _buildFilterChip(1, 'المستخلصات الجارية'),
                  const SizedBox(width: AppTheme.spaceSm),
                  _buildFilterChip(2, 'المعتمدة'),
                  const SizedBox(width: AppTheme.spaceSm),
                  _buildFilterChip(3, 'المحصلة'),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Invoices & Claims Section Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.receipt_long, color: AppTheme.primaryNavy, size: 20),
                    const SizedBox(width: AppTheme.spaceSm),
                    const Text('قائمة المستخلصات والمبيعات المسجلة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spaceMd),

            // Invoices List
            ..._mockSalesInvoices.map((invoice) {
              final statusColor = invoice['statusColor'] as Color;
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
                          color: statusColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: Icon(Icons.description_outlined, color: statusColor, size: 22),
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
                                    invoice['title'],
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '+${(invoice['amount'] as double).toStringAsFixed(2)} ر.س',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.primaryNavy),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${invoice['party']} • ${invoice['date']}', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: statusColor.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(invoice['status'], style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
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
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('إصدار مستخلص / فاتورة مبيعات جديدة', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            OutlinedButton.icon(
              onPressed: () {
                Get.snackbar('تصدير', 'تم تصدير دفتر المبيعات والمستخلصات بصيغة PDF بنجاح');
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSm)),
              ),
              icon: const Icon(Icons.picture_as_pdf, size: 16),
              label: const Text('تصدير دفتر المبيعات PDF'),
            ),
            const SizedBox(height: 20),
          ],
        ),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      ),
    );
  }

  Widget _buildFilterChip(int index, String label) {
    final isSelected = _selectedFilter == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryNavy : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade800,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
