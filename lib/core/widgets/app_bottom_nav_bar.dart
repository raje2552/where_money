import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/customers/presentation/bindings/customers_binding.dart';
import '../../features/customers/presentation/pages/customers_page.dart';
import '../../features/portfolio/presentation/bindings/portfolio_binding.dart';
import '../../features/portfolio/presentation/pages/portfolio_overview_page.dart';
import '../../features/settings/presentation/bindings/settings_binding.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/transactions/presentation/bindings/transactions_binding.dart';
import '../../features/transactions/presentation/pages/transactions_page.dart';
import '../theme/app_theme.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const AppBottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppTheme.primaryNavy,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        if (index == currentIndex) return;
        if (index == 0) {
          Get.offAll(() => const PortfolioOverviewPage(), binding: PortfolioBinding());
        } else if (index == 1) {
          Get.offAll(() => const TransactionsPage(), binding: TransactionsBinding());
        } else if (index == 2) {
          Get.offAll(() => const CustomersPage(), binding: CustomersBinding());
        } else if (index == 3) {
          Get.offAll(() => const SettingsPage(), binding: SettingsBinding());
        }
      },
      items: [
        BottomNavigationBarItem(icon: const Icon(Icons.dashboard), label: 'dashboard'.tr),
        BottomNavigationBarItem(icon: const Icon(Icons.receipt_long), label: 'transactions'.tr),
        BottomNavigationBarItem(icon: const Icon(Icons.group), label: 'customers'.tr),
        BottomNavigationBarItem(icon: const Icon(Icons.settings), label: 'settings'.tr),
      ],
    );
  }
}
