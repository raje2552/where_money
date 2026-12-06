import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/settings/presentation/bindings/settings_binding.dart';
import '../../features/settings/presentation/controllers/settings_controller.dart';

class CurrencySelectorPill extends StatelessWidget {
  const CurrencySelectorPill({super.key});

  static const Map<String, Map<String, String>> currencyData = {
    'SAR': {'flag': '🇸🇦', 'symbol': 'ر.س', 'name': 'الريال السعودي'},
    'USD': {'flag': '🇺🇸', 'symbol': '\$', 'name': 'الدولار الأمريكي'},
    'EUR': {'flag': '🇪🇺', 'symbol': '€', 'name': 'اليورو الأوروبي'},
    'AED': {'flag': '🇦🇪', 'symbol': 'د.إ', 'name': 'الدرهم الإماراتي'},
  };

  void _showCurrencyPicker(BuildContext context, SettingsController controller) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'اختر العملة الرئيسية',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...currencyData.entries.map((entry) {
                final code = entry.key;
                final flag = entry.value['flag']!;
                final symbol = entry.value['symbol']!;
                final name = entry.value['name']!;
                final currentCode = controller.appSettings.value?.primaryCurrency ?? 'SAR';
                final isSelected = currentCode == code;

                return ListTile(
                  leading: Text(flag, style: const TextStyle(fontSize: 22)),
                  title: Text('$code ($symbol)', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  subtitle: Text(name, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  trailing: isSelected ? const Icon(Icons.check_circle, color: Color(0xFF00A896)) : null,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  onTap: () {
                    controller.setCurrency(code, symbol, name);
                    Navigator.pop(ctx);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<SettingsController>()) {
      SettingsBinding().dependencies();
    }
    final controller = Get.find<SettingsController>();

    return Obx(() {
      final code = controller.appSettings.value?.primaryCurrency ?? 'SAR';
      final flag = currencyData[code]?['flag'] ?? '🇸🇦';

      return GestureDetector(
        onTap: () => _showCurrencyPicker(context, controller),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(flag, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 4),
              Text(
                code,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 2),
              const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.black87),
            ],
          ),
        ),
      );
    });
  }
}
