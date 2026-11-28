import '../../domain/entities/app_settings.dart';

class AppSettingsModel extends AppSettings {
  const AppSettingsModel({
    required super.primaryCurrency,
    required super.currencySymbol,
    required super.currencyName,
    required super.availableBalance,
    required super.language,
    required super.isDarkMode,
    required super.masterNotifications,
    required super.financialAlerts,
    required super.inventoryAlerts,
    required super.debtReminders,
    required super.securityAlerts,
    required super.biometricEnabled,
    required super.lastBackupTime,
  });

  factory AppSettingsModel.fromJson(Map<String, dynamic> json) {
    return AppSettingsModel(
      primaryCurrency: json['primaryCurrency'] ?? 'SAR',
      currencySymbol: json['currencySymbol'] ?? 'ر.س',
      currencyName: json['currencyName'] ?? 'الريال السعودي',
      availableBalance: (json['availableBalance'] as num?)?.toDouble() ?? 42850.00,
      language: json['language'] ?? 'ar',
      isDarkMode: json['isDarkMode'] ?? false,
      masterNotifications: json['masterNotifications'] ?? true,
      financialAlerts: json['financialAlerts'] ?? true,
      inventoryAlerts: json['inventoryAlerts'] ?? true,
      debtReminders: json['debtReminders'] ?? true,
      securityAlerts: json['securityAlerts'] ?? true,
      biometricEnabled: json['biometricEnabled'] ?? true,
      lastBackupTime: json['lastBackupTime'] ?? 'اليوم، 09:30 ص',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'primaryCurrency': primaryCurrency,
      'currencySymbol': currencySymbol,
      'currencyName': currencyName,
      'availableBalance': availableBalance,
      'language': language,
      'isDarkMode': isDarkMode,
      'masterNotifications': masterNotifications,
      'financialAlerts': financialAlerts,
      'inventoryAlerts': inventoryAlerts,
      'debtReminders': debtReminders,
      'securityAlerts': securityAlerts,
      'biometricEnabled': biometricEnabled,
      'lastBackupTime': lastBackupTime,
    };
  }

  factory AppSettingsModel.fromEntity(AppSettings settings) {
    return AppSettingsModel(
      primaryCurrency: settings.primaryCurrency,
      currencySymbol: settings.currencySymbol,
      currencyName: settings.currencyName,
      availableBalance: settings.availableBalance,
      language: settings.language,
      isDarkMode: settings.isDarkMode,
      masterNotifications: settings.masterNotifications,
      financialAlerts: settings.financialAlerts,
      inventoryAlerts: settings.inventoryAlerts,
      debtReminders: settings.debtReminders,
      securityAlerts: settings.securityAlerts,
      biometricEnabled: settings.biometricEnabled,
      lastBackupTime: settings.lastBackupTime,
    );
  }
}
