import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../customers/presentation/pages/add_customer_page.dart';
import '../../../customers/presentation/pages/customers_page.dart';

class LinkedCustomersHorizontalList extends StatelessWidget {
  const LinkedCustomersHorizontalList({super.key});

  final List<Map<String, String>> _mockContacts = const [
    {'name': 'فهد', 'fullName': 'فهد الشمري', 'initial': 'ف', 'type': 'عميل'},
    {'name': 'وسيم', 'fullName': 'وسيم القحطاني', 'initial': 'و', 'type': 'عميل'},
    {'name': 'عاصم', 'fullName': 'عاصم العتيبي', 'initial': 'ع', 'type': 'مورد'},
    {'name': 'خالد', 'fullName': 'خالد السبيعي', 'initial': 'خ', 'type': 'مستورد'},
    {'name': 'سعود', 'fullName': 'سعود الدوسري', 'initial': 'س', 'type': 'عميل'},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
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
                    Icon(Icons.people_alt_outlined, color: AppTheme.primaryNavy, size: 20),
                    SizedBox(width: AppTheme.spaceSm),
                    Text(
                      'العملاء والجهات المرتبطة بالنشاط',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () => Get.to(() => const CustomersPage()),
                  child: const Text('عرض الكل (5)', style: TextStyle(fontSize: 11)),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spaceSm),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // Add Story / Add Customer Circle Button
                  GestureDetector(
                    onTap: () => Get.to(() => const AddCustomerPage()),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: Column(
                        children: [
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context).colorScheme.surfaceContainerHigh,
                              border: Border.all(color: Colors.grey.shade300, width: 1.5),
                            ),
                            child: const Icon(Icons.add, size: 26, color: Colors.grey),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'إضافة جديد',
                            style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Customer Story Avatar Circles
                  ...List.generate(_mockContacts.length, (index) {
                    final contact = _mockContacts[index];
                    final colors = [
                      AppTheme.secondaryTeal,
                      AppTheme.primaryNavy,
                      Colors.amber.shade800,
                      AppTheme.successForest,
                      Colors.indigo,
                    ];
                    final color = colors[index % colors.length];

                    return GestureDetector(
                      onTap: () {
                        Get.snackbar(
                          contact['fullName']!,
                          'جهة اتصال مسجلة كـ (${contact['type']})',
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2.5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [color, color.withValues(alpha: 0.4)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 24,
                                backgroundColor: Theme.of(context).cardColor,
                                child: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: color,
                                  child: Text(
                                    contact['initial']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              contact['name']!,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
