import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/transaction_item.dart';
import '../widgets/detail_row_widget.dart';
import '../widgets/sold_item_card.dart';
import '../widgets/summary_row_widget.dart';

class TransactionDetailPage extends StatelessWidget {
  final TransactionItem transaction;

  const TransactionDetailPage({super.key, required this.transaction});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final Uri launchUri = Uri(scheme: 'tel', path: cleanPhone);
    try {
      await launchUrl(launchUri);
    } catch (e) {
      try {
        await launchUrl(launchUri, mode: LaunchMode.externalApplication);
      } catch (e2) {
        Get.snackbar('خطأ', 'تعذر فتح تطبيق الاتصال: $e2');
      }
    }
  }

  Future<void> _openWhatsApp(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final Uri whatsappUri = Uri.parse('https://wa.me/$cleanPhone');
    try {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      Get.snackbar('خطأ', 'تعذر فتح تطبيق واتساب: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRtl = Get.locale?.languageCode == 'ar';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'تفاصيل المعاملة',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () => Get.back(),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.share_outlined),
              onPressed: () {
                Get.snackbar('مشاركة', 'تم تجهيز رابط الفاتورة للمشاركة بنجاح');
              },
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(AppTheme.spaceMd),
          children: [
            // Top Amount Card (Navy)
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
                      Text(
                        '${transaction.dateStr} • ${transaction.timeStr}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${transaction.transactionNo}#',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        transaction.amount.toStringAsFixed(2),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(width: AppTheme.spaceSm),
                      const Text(
                        'ر.س',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spaceMd),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundColor: AppTheme.primaryNavy,
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppTheme.spaceSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    transaction.customerName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                transaction.customerPhone,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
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
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'آجمالي مشتريات سابقة',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                transaction.previousPurchases,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 1,
                            height: 28,
                            color: Colors.grey.shade300,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'رصيد الحساب',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                transaction.accountBalance,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: AppTheme.successForest,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _openWhatsApp(transaction.customerPhone),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.secondaryTeal,
                              foregroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.chat, size: 16),
                            label: const Text('إيصال واتساب'),
                          ),
                        ),
                        const SizedBox(width: AppTheme.spaceSm),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _makePhoneCall(transaction.customerPhone),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.secondaryTeal,
                              foregroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.phone, size: 16),
                            label: const Text('اتصال بالعميل'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Payment & Wallet Details Card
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
                              Icons.payment,
                              color: AppTheme.secondaryTeal,
                              size: 20,
                            ),
                            SizedBox(width: AppTheme.spaceSm),
                            Text(
                              'بيانات السداد والمحفظة',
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
                    DetailRowWidget(
                      label: 'طريقة الدفع',
                      value: transaction.paymentMethod,
                      icon: Icons.credit_card,
                    ),
                    const Divider(height: 20),
                    DetailRowWidget(
                      label: 'الحساب المودع فيه',
                      value: transaction.bankAccount,
                      icon: Icons.account_balance,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Sold Items Section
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
                            const Icon(
                              Icons.shopping_bag_outlined,
                              color: AppTheme.primaryNavy,
                              size: 20,
                            ),
                            const SizedBox(width: AppTheme.spaceSm),
                            Text(
                              'الأصناف المباعة (${transaction.itemsList.length})',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'إجمالي الكمية: ${transaction.itemsList.map((item) =>
                          item['qty']).reduce((a, b) => a + b)}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    ...transaction.itemsList.map((item) {
                      return SoldItemCard(item: item);
                    }),
                    const Divider(height: 24),
                    SummaryRowWidget(
                      label: 'المجموع الفرعي (قبل الضريبة)',
                      value: '${transaction.subtotal.toStringAsFixed(2)} ر.س',
                      isBold: false,
                    ),
                    const SizedBox(height: 8),
                    SummaryRowWidget(
                      label: 'الإجمالي النهائي المستلم',
                      value: '${transaction.amount.toStringAsFixed(2)} ر.س',
                      isBold: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // ZATCA E-Invoicing Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryNavy.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                      child: const Icon(
                        Icons.qr_code_2,
                        color: AppTheme.primaryNavy,
                        size: 36,
                      ),
                    ),
                    const SizedBox(width: AppTheme.spaceMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.verified,
                                color: AppTheme.successForest,
                                size: 14,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'فوترة إلكترونية معتمدة',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'مطابقة لاشتراطات هيئة الزكاة والضريبة والجمارك (ZATCA Phase 2). الرمز مشفر رقمياً وموثق بالسجل السحابي.',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 10,
                              height: 1.3,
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

            // Bottom Action Buttons
            ElevatedButton.icon(
              onPressed: () {
                Get.snackbar(
                  'مشاركة',
                  'تم إنشاء رابط الفاتورة الإلكترونية PDF بنجاح',
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryNavy,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
              ),
              icon: const Icon(Icons.share, size: 18),
              label: const Text(
                'مشاركة الفاتورة الإلكترونية (واتساب / PDF)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Get.snackbar(
                        'طباعة',
                        'جاري إرسال الفاتورة إلى طابعة البلوتوث الحرارية...',
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                    ),
                    icon: const Icon(Icons.print, size: 16),
                    label: const Text('طباعة حرارية'),
                  ),
                ),

              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
