import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/preferences_service.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/currency_converter.dart';
import '../../../portfolio/presentation/controllers/portfolio_controller.dart';
import '../../../transactions/presentation/controllers/transactions_controller.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/usecases/get_app_settings.dart';
import '../../domain/usecases/update_app_settings.dart';

class SettingsController extends GetxController {
  final GetAppSettings getAppSettingsUseCase;
  final UpdateAppSettings updateAppSettingsUseCase;

  SettingsController({
    required this.getAppSettingsUseCase,
    required this.updateAppSettingsUseCase,
  });

  var isLoading = false.obs;
  var isBackingUp = false.obs;
  
  Rxn<AppSettings> appSettings = Rxn<AppSettings>();
  Rxn<UserProfile> userProfile = Rxn<UserProfile>();

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  void loadSettings() async {
    isLoading.value = true;
    final prefs = Get.find<SharedPreferences>();
    
    final savedLang = prefs.getString(PreferencesService.keyLang) ?? 'ar';
    final savedDark = prefs.getBool(PreferencesService.keyIsDarkMode) ?? false;
    final savedMode = prefs.getString(PreferencesService.keyAccountMode) ?? 'personal';
    final savedCurrency = prefs.getString(PreferencesService.keyCurrencyCode) ?? 'SAR';
    final savedSymbol = CurrencyConverter.symbols[savedCurrency] ?? 'ر.س';

    final result = await getAppSettingsUseCase(const NoParams());
    result.fold(
      (failure) => Get.snackbar('Error', failure.message),
      (settings) {
        final convertedBalance = CurrencyConverter.convert(settings.availableBalance, settings.primaryCurrency, savedCurrency);
        appSettings.value = settings.copyWith(
          language: savedLang,
          isDarkMode: savedDark,
          primaryCurrency: savedCurrency,
          currencySymbol: savedSymbol,
          availableBalance: convertedBalance,
        );
      },
    );

    userProfile.value = UserProfile(
      name: 'طارق المنصور',
      email: 'tariq.mansoor@example.com',
      phone: '+966 50 966 1904',
      isVerified: true,
      avatarUrl: '',
      activeMode: savedMode,
    );

    isLoading.value = false;
  }

  void setMode(String mode) async {
    if (userProfile.value != null) {
      userProfile.value = userProfile.value!.copyWith(activeMode: mode);
      await PreferencesService.setAccountMode(mode);
      Get.snackbar(
        'active_operating_mode'.tr,
        mode == 'personal' ? 'mode_personal_active'.tr : 'mode_store_active'.tr,
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  void updateUserProfile({String? name, String? email, String? phone}) {
    if (userProfile.value != null) {
      userProfile.value = userProfile.value!.copyWith(
        name: name,
        email: email,
        phone: phone,
      );
      Get.snackbar('الملف الشخصي', 'تم حفظ التغييرات بنجاح');
    }
  }

  void setCurrency(String code, String symbol, String name) async {
    if (appSettings.value != null) {
      final oldCurrency = appSettings.value!.primaryCurrency;
      final oldBalance = appSettings.value!.availableBalance;
      
      final convertedBalance = CurrencyConverter.convert(oldBalance, oldCurrency, code);

      final updated = appSettings.value!.copyWith(
        primaryCurrency: code,
        currencySymbol: symbol,
        currencyName: name,
        availableBalance: convertedBalance,
      );
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
      await PreferencesService.setCurrencyCode(code);

      // Trigger instant currency update on PortfolioController if registered
      if (Get.isRegistered<PortfolioController>()) {
        Get.find<PortfolioController>().fetchPortfolioData();
      }

      // Trigger instant currency update on TransactionsController if registered
      if (Get.isRegistered<TransactionsController>()) {
        Get.find<TransactionsController>().loadTransactions();
      }

      Get.snackbar('primary_system_currency'.tr, '$code ($symbol)');
    }
  }

  void updateBalance(double newBalance) {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(availableBalance: newBalance);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
      Get.snackbar('actual_available_cash'.tr, '${updated.availableBalance} ${updated.currencySymbol}');
    }
  }

  void toggleLanguage(String lang) async {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(language: lang);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
      
      await PreferencesService.setLanguage(lang);
      Get.updateLocale(Locale(lang));
      
      Get.snackbar('ui_language'.tr, lang == 'ar' ? 'arabic_rtl'.tr : 'english_ltr'.tr);
    }
  }

  void toggleTheme(bool isDark) async {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(isDarkMode: isDark);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);

      await PreferencesService.setIsDarkMode(isDark);
      Get.changeThemeMode(isDark ? ThemeMode.dark : ThemeMode.light);
      
      Get.snackbar('appearance_and_theme'.tr, isDark ? 'dark_mode'.tr : 'light_mode'.tr);
    }
  }

  void toggleMasterNotifications(bool enabled) {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(masterNotifications: enabled);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
    }
  }

  void toggleFinancialAlerts(bool val) {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(financialAlerts: val);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
    }
  }

  void toggleInventoryAlerts(bool val) {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(inventoryAlerts: val);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
    }
  }

  void toggleDebtReminders(bool val) {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(debtReminders: val);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
    }
  }

  void toggleSecurityAlerts(bool val) {
    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(securityAlerts: val);
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
    }
  }

  void triggerBackup() async {
    isBackingUp.value = true;
    await Future.delayed(const Duration(milliseconds: 1200));
    isBackingUp.value = false;

    if (appSettings.value != null) {
      final updated = appSettings.value!.copyWith(lastBackupTime: 'اليوم، 10:00 ص');
      appSettings.value = updated;
      updateAppSettingsUseCase(updated);
    }

    Get.snackbar('cloud_backup'.tr, 'cloud_backup_now'.tr);
  }
}
