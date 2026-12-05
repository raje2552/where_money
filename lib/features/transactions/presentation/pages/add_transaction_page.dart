import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../customers/presentation/pages/add_customer_page.dart';
import '../../domain/entities/transaction_item.dart';
import '../controllers/transactions_controller.dart';
import '../widgets/classification_chip_widget.dart';
import '../widgets/operation_type_tab_widget.dart';
import '../widgets/payment_account_card_widget.dart';
import '../widgets/quick_add_amount_button.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  int _selectedTypeTab = 0; // 0: قبض / بيع, 1: مصروف, 2: شراء مخزون, 3: مناقلة
  double _amount = 1250.00;
  int _selectedPaymentAccount = 0; // 0: بنك الراجحي, 1: صندوق الكاشير, 2: شبكة مدى, 3: آجل/ذمم
  int _selectedClassification = 0; // 0: مبيعات منتجات, 1: دفعة مستخلص, 2: استشارات, 3: أخرى
  bool _vatEnabled = true;
  bool _eInvoiceChecked = true;
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  String _formatCurrentDateStr() {
    final now = DateTime.now();
    const weekdays = ['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];
    const months = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'];
    final weekday = weekdays[now.weekday - 1];
    final month = months[now.month - 1];
    return 'اليوم — $weekday ${now.day} $month';
  }

  String _formatCurrentTimeStr() {
    final now = DateTime.now();
    final hour = now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour);
    final period = now.hour >= 12 ? 'م' : 'ص';
    final minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute $period';
  }

  void _addAmount(double value) {
    setState(() {
      _amount += value;
    });
  }

  void _submitTransaction() {
    final currentDateStr = _formatCurrentDateStr();
    final currentTimeStr = _formatCurrentTimeStr();

    if (Get.isRegistered<TransactionsController>()) {
      final controller = Get.find<TransactionsController>();

      final newItem = TransactionItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        transactionNo: 'TRX-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        title: _selectedClassification == 0
            ? 'مبيعات منتجات'
            : (_selectedClassification == 1 ? 'دفعة مستخلص' : 'معاملة جديدة'),
        subtitle: _selectedPaymentAccount == 0
            ? 'بنك الراجحي التجاري'
            : (_selectedPaymentAccount == 1
                ? 'صندوق الكاشير'
                : (_selectedPaymentAccount == 2 ? 'شبكة مدى (POS)' : 'آجل / ذمم')),
        amount: _amount,
        dateStr: currentDateStr,
        timeStr: currentTimeStr,
        category: _selectedTypeTab == 0
            ? 'POS'
            : (_selectedTypeTab == 1 ? 'Expense' : (_selectedTypeTab == 2 ? 'Supplier' : 'Transfer')),
        badgeText: _vatEnabled ? 'ZATCA 2' : 'نقدي',
        isPositive: _selectedTypeTab == 0 || _selectedTypeTab == 3,
        customerName: 'فهد الشمري (مؤسسة الأفق)',
        customerPhone: '+966 50 123 4567',
        previousPurchases: '3,450.00 ر.س',
        accountBalance: '0.00 ر.س',
        paymentMethod: _selectedPaymentAccount == 0
            ? 'بنك الراجحي التجاري'
            : (_selectedPaymentAccount == 1
                ? 'صندوق الكاشير'
                : (_selectedPaymentAccount == 2 ? 'شبكة مدى (POS)' : 'آجل / ذمم')),
        cardRef: 'MADA-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        bankAccount: 'الصندوق الرئيسي (تموينات النور)',
        estimatedProfit: '+${(_amount * 0.3).toStringAsFixed(2)} ر.س (30%)',
        subtotal: _vatEnabled ? _amount / 1.15 : _amount,
        vat: _vatEnabled ? _amount - (_amount / 1.15) : 0.0,
        itemsList: [
          {'name': 'صنف جديد في المعاملة', 'qty': 1, 'unitPrice': _amount, 'total': _amount, 'cost': _amount * 0.7, 'profit': _amount * 0.3},
        ],
      );

      controller.addTransactionItem(newItem);
    }

    Get.back();
    Get.snackbar(
      'تم تسجيل العملية بنجاح',
      'تمت إضافة معاملة جديدة بقيمة ${_amount.toStringAsFixed(2)} ر.س',
      backgroundColor: AppTheme.successForest.withValues(alpha: 0.15),
      colorText: AppTheme.successForest,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRtl = Get.locale?.languageCode == 'ar';

    final vatAmount = _vatEnabled ? _amount - (_amount / 1.15) : 0.0;
    final netAmount = _amount - vatAmount;

    final currentDateStr = _formatCurrentDateStr();
    final currentTimeStr = _formatCurrentTimeStr();

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تسجيل عملية جديدة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Get.back(),
          ),
          actions: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: CircleAvatar(
                backgroundColor: AppTheme.primaryNavy,
                radius: 16,
                child: Icon(Icons.person, color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(AppTheme.spaceMd),
          children: [
            // Operation Type Tabs using OperationTypeTabWidget Custom Widget
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                children: [
                  OperationTypeTabWidget(
                    index: 0,
                    label: 'قبض / بيع',
                    icon: Icons.arrow_downward,
                    color: AppTheme.successForest,
                    isSelected: _selectedTypeTab == 0,
                    onTap: () => setState(() => _selectedTypeTab = 0),
                  ),
                  OperationTypeTabWidget(
                    index: 1,
                    label: 'مصروف',
                    icon: Icons.arrow_upward,
                    color: AppTheme.errorCrimson,
                    isSelected: _selectedTypeTab == 1,
                    onTap: () => setState(() => _selectedTypeTab = 1),
                  ),
                  OperationTypeTabWidget(
                    index: 2,
                    label: 'شراء مخزون',
                    icon: Icons.inventory,
                    color: Colors.amber.shade800,
                    isSelected: _selectedTypeTab == 2,
                    onTap: () => setState(() => _selectedTypeTab = 2),
                  ),
                  OperationTypeTabWidget(
                    index: 3,
                    label: 'مناقلة',
                    icon: Icons.swap_horiz,
                    color: AppTheme.secondaryTeal,
                    isSelected: _selectedTypeTab == 3,
                    onTap: () => setState(() => _selectedTypeTab = 3),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Amount Entry Card using QuickAddAmountButton Custom Widget
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryTeal.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppTheme.secondaryTeal, shape: BoxShape.circle)),
                          const SizedBox(width: 6),
                          const Text('تحصيل إيراد نقدي / بنكي', style: TextStyle(color: AppTheme.secondaryTeal, fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          _amount.toStringAsFixed(2),
                          style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: AppTheme.primaryNavy, fontFamily: 'Inter'),
                        ),
                        const SizedBox(width: AppTheme.spaceSm),
                        const Text('ر.س', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text('ألف ومئتان وخمسون ريال سعودي فقط', style: TextStyle(color: Colors.grey, fontSize: 11)),
                    const SizedBox(height: AppTheme.spaceMd),
                    // Quick Add Amount Buttons using QuickAddAmountButton
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        QuickAddAmountButton(label: '+50 ر.س', onTap: () => _addAmount(50)),
                        const SizedBox(width: AppTheme.spaceSm),
                        QuickAddAmountButton(label: '+100 ر.س', onTap: () => _addAmount(100)),
                        const SizedBox(width: AppTheme.spaceSm),
                        QuickAddAmountButton(label: '+500 ر.س', onTap: () => _addAmount(500)),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceSm),
                    if (_vatEnabled)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.successForest.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.verified, color: AppTheme.successForest, size: 12),
                            SizedBox(width: 4),
                            Text('شامل الضريبة 15%', style: TextStyle(color: AppTheme.successForest, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Target Entity & Payment Account Selector Card using PaymentAccountCardWidget Custom Widget
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryNavy.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                          ),
                          child: const Icon(Icons.business, color: AppTheme.primaryNavy, size: 20),
                        ),
                        const SizedBox(width: AppTheme.spaceSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('المنشأة المستهدفة', style: TextStyle(color: Colors.grey, fontSize: 11)),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Expanded(
                                    child: Text('شركة آفاق للمقاولات والتوريدات', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.swap_horiz, size: 18, color: AppTheme.secondaryTeal),
                                    onPressed: () {},
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    Text('الحساب المودع فيه / وسيلة الاستلام:', style: TextStyle(color: Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: AppTheme.spaceSm),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 2.2,
                      crossAxisSpacing: AppTheme.spaceSm,
                      mainAxisSpacing: AppTheme.spaceSm,
                      children: [
                        PaymentAccountCardWidget(
                          index: 0,
                          title: 'بنك الراجحي التجاري',
                          subtitle: 'جاري (..9402)',
                          icon: Icons.account_balance,
                          isSelected: _selectedPaymentAccount == 0,
                          onTap: () => setState(() => _selectedPaymentAccount = 0),
                        ),
                        PaymentAccountCardWidget(
                          index: 1,
                          title: 'صندوق الكاشير',
                          subtitle: 'الفرع الرئيسي',
                          icon: Icons.point_of_sale,
                          isSelected: _selectedPaymentAccount == 1,
                          onTap: () => setState(() => _selectedPaymentAccount = 1),
                        ),
                        PaymentAccountCardWidget(
                          index: 2,
                          title: 'شبكة مدى (POS)',
                          subtitle: 'تسوية فورية',
                          icon: Icons.credit_card,
                          isSelected: _selectedPaymentAccount == 2,
                          onTap: () => setState(() => _selectedPaymentAccount = 2),
                        ),
                        PaymentAccountCardWidget(
                          index: 3,
                          title: 'آجل / ذمم مدينة',
                          subtitle: 'مستحق لاحقاً',
                          icon: Icons.history,
                          isSelected: _selectedPaymentAccount == 3,
                          onTap: () => setState(() => _selectedPaymentAccount = 3),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Customer / Party & Classification Card using ClassificationChipWidget Custom Widget
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('الطرف الآخر (العميل):', style: TextStyle(color: Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.bold)),
                        TextButton.icon(
                          onPressed: () => Get.to(() => const AddCustomerPage()),
                          icon: const Icon(Icons.person_add, size: 16, color: AppTheme.secondaryTeal),
                          label: const Text('+ عميل جديد', style: TextStyle(color: AppTheme.secondaryTeal, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 18,
                            backgroundColor: AppTheme.primaryNavy,
                            child: Text('ف', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('فهد الشمري (مؤسسة الأفق)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                const SizedBox(height: 2),
                                Text('عميل دائم • رصيد سابق: 0.00 ر.س', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: Colors.grey),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spaceMd),
                    Text('تصنيف العملية:', style: TextStyle(color: Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: AppTheme.spaceSm),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ClassificationChipWidget(
                            index: 0,
                            label: 'مبيعات منتجات',
                            isSelected: _selectedClassification == 0,
                            onTap: () => setState(() => _selectedClassification = 0),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          ClassificationChipWidget(
                            index: 1,
                            label: 'دفعة مستخلص',
                            isSelected: _selectedClassification == 1,
                            onTap: () => setState(() => _selectedClassification = 1),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          ClassificationChipWidget(
                            index: 2,
                            label: 'استشارات وخدمات',
                            isSelected: _selectedClassification == 2,
                            onTap: () => setState(() => _selectedClassification = 2),
                          ),
                          const SizedBox(width: AppTheme.spaceSm),
                          ClassificationChipWidget(
                            index: 3,
                            label: 'أخرى',
                            isSelected: _selectedClassification == 3,
                            onTap: () => setState(() => _selectedClassification = 3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // VAT & ZATCA Tax Calculation Card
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
                            Icon(Icons.verified_outlined, color: AppTheme.secondaryTeal, size: 20),
                            SizedBox(width: AppTheme.spaceSm),
                            Text('تطبيق ضريبة القيمة المضافة (15%)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          ],
                        ),
                        Switch(
                          value: _vatEnabled,
                          onChanged: (v) => setState(() => _vatEnabled = v),
                          activeThumbColor: AppTheme.secondaryTeal,
                        ),
                      ],
                    ),
                    const Text('نظام هيئة الزكاة والضريبة والجمارك', style: TextStyle(color: Colors.grey, fontSize: 11)),
                    if (_vatEnabled) ...[
                      const SizedBox(height: AppTheme.spaceMd),
                      Container(
                        padding: const EdgeInsets.all(AppTheme.spaceMd),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('المبلغ الخاضع للضريبة:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                Text('${netAmount.toStringAsFixed(2)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Text('ضريبة القيمة المضافة (15%):', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: AppTheme.secondaryTeal.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      child: const Text('ZATCA', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.secondaryTeal)),
                                    ),
                                  ],
                                ),
                                Text('${vatAmount.toStringAsFixed(2)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.secondaryTeal)),
                              ],
                            ),
                            const Divider(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('الإجمالي النهائي:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.primaryNavy)),
                                Text('${_amount.toStringAsFixed(2)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.primaryNavy)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppTheme.spaceSm),
                      CheckboxListTile(
                        value: _eInvoiceChecked,
                        onChanged: (v) => setState(() => _eInvoiceChecked = v ?? true),
                        title: const Text('إصدار فاتورة إلكترونية ضريبية معتمدة فوراً (رمز الاستجابة السريع QR)', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
                        activeColor: AppTheme.secondaryTeal,
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Date & Time Card (Automatic system time)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.calendar_month, color: AppTheme.primaryNavy, size: 20),
                        const SizedBox(width: AppTheme.spaceSm),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('تاريخ ووقت المعاملة (تلقائي):', style: TextStyle(color: Colors.grey, fontSize: 11)),
                            const SizedBox(height: 2),
                            Text('$currentDateStr - $currentTimeStr', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryTeal.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text('وقت الجهاز', style: TextStyle(color: AppTheme.secondaryTeal, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Notes / Statement Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('بيان / ملاحظات المعاملة:', style: TextStyle(color: Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: AppTheme.spaceSm),
                    TextField(
                      controller: _notesController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: 'مثال: دفعة تحت الحساب لمشروع الياسمين توريد مواد...',
                        hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                        filled: true,
                        fillColor: theme.colorScheme.surfaceContainerLow,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSm), borderSide: BorderSide.none),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // OCR Attachment Upload Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spaceMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('المرفقات والإيصالات:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.secondaryTeal.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('OCR ذكي متوفر', style: TextStyle(color: AppTheme.secondaryTeal, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spaceSm),
                    InkWell(
                      onTap: () {
                        Get.snackbar('OCR', 'جاري فتح الكاميرا لالتقاط صورة الإيصال ومعالجتها ذكياً');
                      },
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      child: Container(
                        padding: const EdgeInsets.all(AppTheme.spaceLg),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                          border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.camera_alt_outlined, color: Colors.grey.shade600, size: 32),
                            const SizedBox(height: AppTheme.spaceSm),
                            const Text('التقاط أو إرفاق صورة السند / الإيصال', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            const SizedBox(height: 2),
                            Text('سيتم قراءة البيانات تلقائياً وتأكيدها', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Submit Buttons
            ElevatedButton.icon(
              onPressed: _submitTransaction,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryNavy,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
              ),
              icon: const Icon(Icons.check_circle_outline),
              label: Text('حفظ وتأكيد العملية (${_amount.toStringAsFixed(2)} ر.س)', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ),
            const SizedBox(height: AppTheme.spaceSm),
            OutlinedButton.icon(
              onPressed: () {
                Get.back();
                Get.snackbar('مسودة', 'تم حفظ المعاملة كمسودة للطباعة لاحقاً');
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(46),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSm)),
              ),
              icon: const Icon(Icons.print, size: 16),
              label: const Text('حفظ كمسودة وطباعة سند القبض'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
