import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../controllers/portfolio_controller.dart';
import '../widgets/entity_type_card.dart';
import '../widgets/inventory_option_card.dart';

class BusinessEntitySetupPage extends StatefulWidget {
  const BusinessEntitySetupPage({super.key});

  @override
  State<BusinessEntitySetupPage> createState() => _BusinessEntitySetupPageState();
}

class _BusinessEntitySetupPageState extends State<BusinessEntitySetupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'شركة أفق الحلول اللوجستية');
  final _crController = TextEditingController(text: '1010784920');
  final _vatController = TextEditingController(text: '310492817400003');
  final _capitalController = TextEditingController(text: '50,000.00');

  String _selectedEntityType = 'sole';
  String _selectedSector = 'نقل ولوجستيات وتوريد';
  bool _vatEnabled = true;
  String _inventoryMethod = 'fifo';
  Color _accentColor = AppTheme.secondaryTeal;

  final List<String> _sectors = [
    'نقل ولوجستيات وتوريد',
    'مطاعم ومقاهي وضيافة',
    'تجارة جملة وتجزئة',
    'تقنية معلومات وبرمجيات',
    'مقاولات وإنشاءات وتشطيب',
    'خدمات مهنية واستشارات',
    'آخرى'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _crController.dispose();
    _vatController.dispose();
    _capitalController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final controller = Get.find<PortfolioController>();

      final cleanCapitalString = _capitalController.text.replaceAll(',', '');
      final capital = double.tryParse(cleanCapitalString) ?? 50000.0;

      final success = await controller.addNewEntity(
        name: _nameController.text.trim(),
        commercialRegister: _crController.text.trim(),
        location: _selectedSector.contains('نقل') ? 'الرياض' : 'فرع جديد',
        initialCapital: capital,
        entityType: _selectedEntityType,
        sector: _selectedSector,
      );

      if (success) {
        Get.back();
        Get.snackbar(
          'تم التأسيس بنجاح',
          'تمت إضافة المنشأة إلى محفظتك الاستثمارية',
          backgroundColor: AppTheme.successForest.withValues(alpha: 0.1),
          colorText: AppTheme.successForest,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.find<PortfolioController>();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Business Entity Setup'),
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
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              const SizedBox(height: AppTheme.spaceMd),
              Row(
                children: [
                  const CircleAvatar(
                    radius: 12,
                    backgroundColor: AppTheme.primaryNavy,
                    child: Text(
                      '1',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'الهوية والتصنيف',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  Expanded(
                    child: Container(
                      height: 2,
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      color: AppTheme.primaryNavy,
                    ),
                  ),
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    child: const Text(
                      '2',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'المالية والضرائب',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Section 1: Entity Details & Identity
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.badge_outlined,
                                color: AppTheme.secondaryTeal,
                                size: 22,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'بيانات المنشأة',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'نوع الكيان القانوني',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 2.2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        children: [
                          EntityTypeCard(
                            type: 'llc',
                            title: 'شركة ذات مسؤولية محدودة',
                            icon: Icons.corporate_fare,
                            isSelected: _selectedEntityType == 'llc',
                            onTap: () => setState(() => _selectedEntityType = 'llc'),
                          ),
                          EntityTypeCard(
                            type: 'sole',
                            title: 'مؤسسة فردية',
                            icon: Icons.storefront,
                            isSelected: _selectedEntityType == 'sole',
                            onTap: () => setState(() => _selectedEntityType = 'sole'),
                          ),
                          EntityTypeCard(
                            type: 'ecom',
                            title: 'متجر إلكتروني',
                            icon: Icons.shopping_cart,
                            isSelected: _selectedEntityType == 'ecom',
                            onTap: () => setState(() => _selectedEntityType = 'ecom'),
                          ),
                          EntityTypeCard(
                            type: 'services',
                            title: 'نشاط مهني / خدماتي',
                            icon: Icons.design_services,
                            isSelected: _selectedEntityType == 'services',
                            onTap: () => setState(() => _selectedEntityType = 'services'),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTheme.spaceLg),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'اسم الشركة أو النشاط التجاري',
                          prefixIcon: Icon(Icons.apartment),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.isEmpty)
                            ? 'يرجى إدخال اسم المنشأة'
                            : null,
                      ),
                      const SizedBox(height: AppTheme.spaceLg),
                      const Text(
                        'تخصيص الهوية البصرية في المحفظة',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: _accentColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.rocket_launch,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'شعار ولون التمييز',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    Text(
                                      'يظهر في تقارير الميزانية',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                AppTheme.secondaryTeal,
                                AppTheme.primaryNavy,
                                Colors.amber.shade700,
                                Colors.grey.shade800,
                              ].map((c) {
                                final isSelected = _accentColor == c;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _accentColor = c),
                                  child: Container(
                                    margin: const EdgeInsets.only(left: 6),
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: c,
                                      shape: BoxShape.circle,
                                      border: isSelected
                                          ? Border.all(
                                              color: Colors.white,
                                              width: 2,
                                            )
                                          : null,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Section 2: Sector & Currency
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.category_outlined,
                            color: AppTheme.secondaryTeal,
                            size: 22,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'القطاع والعملة التشغيلية',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedSector,
                        decoration: const InputDecoration(
                          labelText: 'قطاع النشاط الرئيسي',
                          prefixIcon: Icon(Icons.forklift),
                          border: OutlineInputBorder(),
                        ),
                        items: _sectors
                            .map(
                              (s) => DropdownMenuItem(value: s, child: Text(s)),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _selectedSector = v);
                        },
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 16,
                                  backgroundColor: AppTheme.secondaryTeal
                                      .withValues(alpha: 0.2),
                                  child: const Text(
                                    'SAR',
                                    style: TextStyle(
                                      color: AppTheme.secondaryTeal,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'الريال السعودي (ر.س)',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    Text(
                                      'عملة القوائم والتقارير الرسمية',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text('تغيير العملة'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Section 3: Financial & Tax Structure
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.account_balance_outlined,
                                color: AppTheme.secondaryTeal,
                                size: 22,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'الهيكل المالي والضريبي',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.lock_outline,
                            color: AppTheme.secondaryTeal,
                            size: 18,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'ضريبة القيمة المضافة (15%)',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'هيئة الزكاة',
                                      style: TextStyle(
                                        color: AppTheme.secondaryTeal,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'إصدار فواتير إلكترونية متوافقة مع المرحلة الثانية',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Switch(
                              value: _vatEnabled,
                              onChanged: (v) => setState(() => _vatEnabled = v),
                              activeThumbColor: AppTheme.secondaryTeal,
                            ),
                          ],
                        ),
                      ),
                      if (_vatEnabled) ...[
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _vatController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'الرقم الضريبي المستقل (15 رقماً)',
                            prefixIcon: Icon(
                              Icons.pin,
                              color: AppTheme.secondaryTeal,
                            ),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      const Text(
                        'طريقة تقييم المخزون',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: InventoryOptionCard(
                              val: 'fifo',
                              title: 'FIFO - الوارد أولاً يصرف أولاً',
                              subtitle: 'الأنسب للتجارة',
                              isSelected: _inventoryMethod == 'fifo',
                              onTap: () => setState(() => _inventoryMethod = 'fifo'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InventoryOptionCard(
                              val: 'none',
                              title: 'بدون مخزون سلعي',
                              subtitle: 'أنشطة خدمية بحتة',
                              isSelected: _inventoryMethod == 'none',
                              onTap: () => setState(() => _inventoryMethod = 'none'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'رأس المال الافتتاحي أو السيولة في الصندوق',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _capitalController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.attach_money),
                          suffixText: 'ر.س',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spaceXl),


              // Actions Buttons
              Obx(() {
                return Column(
                  children: [
                    ElevatedButton.icon(
                      onPressed: controller.isSubmitting.value
                          ? null
                          : _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryNavy,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(50),
                      ),
                      icon: controller.isSubmitting.value
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.add_business),
                      label: Text(
                        controller.isSubmitting.value
                            ? 'جارٍ تهيئة الدفاتر المحاسبية...'
                            : 'تأسيس الشركة وضمها للمحفظة',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      child: const Text('حفظ كمسودة والرجوع'),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
