import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_filter_chip.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_secondary_button.dart';
import '../../../../core/widgets/financial_row_tile.dart';
import '../../../transactions/presentation/pages/add_transaction_page.dart';
import '../../domain/entities/business_entity.dart';

class AssetsLedgerPage extends StatefulWidget {
  final BusinessEntity? entity;

  const AssetsLedgerPage({super.key, this.entity});

  @override
  State<AssetsLedgerPage> createState() => _AssetsLedgerPageState();
}

class _AssetsLedgerPageState extends State<AssetsLedgerPage> {
  int _selectedFilter = 0; // 0: الكل, 1: المعدات والآلات, 2: المخزون ومواد البناء, 3: المركبات

  final List<Map<String, dynamic>> _mockAssetsItems = const [
    {
      'title': 'مضخة خرسانة مستعملة موديل 2022',
      'subtitle': 'المعدات والآلات الثقيلة • إهلاك 10%',
      'amount': 26000.00,
      'status': 'حالة جيدة',
      'statusColor': AppTheme.successForest,
      'icon': Icons.precision_manufacturing,
    },
    {
      'title': 'شاحنة نقل خلاطة خرسانة سعة 12م³',
      'subtitle': 'المركبات والسيارات • أصل رأسمالي',
      'amount': 184000.00,
      'status': 'نشطة بالخدمة',
      'statusColor': AppTheme.secondaryTeal,
      'icon': Icons.fire_truck_outlined,
    },
    {
      'title': 'مخزون حديد تسليح سابك 12 ملم (15 طن)',
      'subtitle': 'المخزون ومواد البناء • مستودع حي الياسمين',
      'amount': 58500.00,
      'status': 'مخزون متاح',
      'statusColor': Colors.amber,
      'icon': Icons.inventory_2_outlined,
    },
    {
      'title': 'مخزون أسمنت مقاوم للكبريتات (400 كيس)',
      'subtitle': 'المخزون ومواد البناء • مستودع الفرع الرئيسي',
      'amount': 51500.00,
      'status': 'مخزون متاح',
      'statusColor': Colors.amber,
      'icon': Icons.inventory_2_outlined,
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
              const Text('سجل الأصول والمخزون والمعدات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('$entityName • 14 أصلاً ومعدة', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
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
            // Assets Hero Summary Card (Navy)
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
                          Icon(Icons.inventory_2_outlined, color: AppTheme.secondaryTeal, size: 20),
                          SizedBox(width: 8),
                          Text('القيمة الدفترية الإجمالية للأصول والمخزون', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryTeal.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: const Text('14 أصلاً ومعدة', style: TextStyle(color: AppTheme.secondaryTeal, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '320,000.00',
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
                              Text('المعدات والآلات الثقيلة', style: TextStyle(color: Colors.white70, fontSize: 11)),
                              SizedBox(height: 4),
                              Text('210,000.00 ر.س', style: TextStyle(color: AppTheme.successForest, fontSize: 14, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 36, color: Colors.white24),
                        const SizedBox(width: AppTheme.spaceMd),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('المخزون ومواد التشييد', style: TextStyle(color: Colors.white70, fontSize: 11)),
                              SizedBox(height: 4),
                              Text('110,000.00 ر.س', style: TextStyle(color: AppTheme.secondaryTeal, fontSize: 14, fontWeight: FontWeight.bold)),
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

            // Filter Chips Row using AppFilterChip Custom Widget from Core
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  AppFilterChip(
                    index: 0,
                    label: 'الكل (14)',
                    isSelected: _selectedFilter == 0,
                    onTap: () => setState(() => _selectedFilter = 0),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),
                  AppFilterChip(
                    index: 1,
                    label: 'المعدات والآلات',
                    isSelected: _selectedFilter == 1,
                    onTap: () => setState(() => _selectedFilter = 1),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),
                  AppFilterChip(
                    index: 2,
                    label: 'المخزون ومواد التشييد',
                    isSelected: _selectedFilter == 2,
                    onTap: () => setState(() => _selectedFilter = 2),
                  ),
                  const SizedBox(width: AppTheme.spaceSm),
                  AppFilterChip(
                    index: 3,
                    label: 'المركبات والسيارات',
                    isSelected: _selectedFilter == 3,
                    onTap: () => setState(() => _selectedFilter = 3),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Assets Section Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.precision_manufacturing, color: AppTheme.primaryNavy, size: 20),
                    const SizedBox(width: AppTheme.spaceSm),
                    const Text('سجل الأصول والمخزون المسجل', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spaceMd),

            // Assets List using FinancialRowTile Custom Widget from Core
            ..._mockAssetsItems.map((asset) {
              return FinancialRowTile(
                title: asset['title'] as String,
                subtitle: asset['subtitle'] as String,
                amount: asset['amount'] as double,
                iconData: asset['icon'] as IconData,
                iconColor: asset['statusColor'] as Color,
                isPositive: true,
              );
            }),
            const SizedBox(height: AppTheme.spaceLg),

            // Action Buttons using Core AppPrimaryButton & AppSecondaryButton
            AppPrimaryButton(
              label: 'تسجيل أصل أو مخزون جديد',
              icon: Icons.add_box_outlined,
              onPressed: () => Get.to(() => const AddTransactionPage()),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            AppSecondaryButton(
              label: 'تصدير سجل الأصول PDF',
              icon: Icons.picture_as_pdf,
              onPressed: () {
                Get.snackbar('تصدير', 'تم تصدير سجل الأصول والمخزون بصيغة PDF بنجاح');
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      ),
    );
  }
}
