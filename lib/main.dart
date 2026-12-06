import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/localization/app_translations.dart';
import 'core/services/preferences_service.dart';
import 'core/theme/app_theme.dart';
import 'features/portfolio/presentation/bindings/portfolio_binding.dart';
import 'features/portfolio/presentation/pages/portfolio_overview_page.dart';
import 'features/settings/presentation/bindings/settings_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  
  final storage = GetStorage();
  Get.put<GetStorage>(storage);

  final prefs = await SharedPreferences.getInstance();
  Get.put<SharedPreferences>(prefs);
  
  PortfolioBinding().dependencies();
  SettingsBinding().dependencies();

  // Read saved preferences on startup
  final savedLang = prefs.getString(PreferencesService.keyLang) ?? 'ar';
  final savedDark = prefs.getBool(PreferencesService.keyIsDarkMode) ?? false;

  runApp(WhereMoneyApp(savedLang: savedLang, savedDark: savedDark));
}

class WhereMoneyApp extends StatelessWidget {
  final String savedLang;
  final bool savedDark;

  const WhereMoneyApp({
    super.key,
    this.savedLang = 'ar',
    this.savedDark = false,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Where Is My Money',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: Locale(savedLang),
      fallbackLocale: const Locale('ar'),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: savedDark ? ThemeMode.dark : ThemeMode.light,
      home: const PortfolioOverviewPage(),
    );
  }
}
