import 'package:equatable/equatable.dart';

class AppSettings extends Equatable {
  final String primaryCurrency; // 'SAR', 'USD', 'EUR', 'AED'
  final String currencySymbol;  // 'ر.س', '$', '€', 'د.إ'
  final String currencyName;    // 'الريال السعودي', etc.
  final double availableBalance;
  final String language;        // 'ar' or 'en'
  final bool isDarkMode;
  final bool masterNotifications;
  final bool financialAlerts;
  final bool inventoryAlerts;
  final bool debtReminders;
  final bool securityAlerts;
  final bool biometricEnabled;
  final String lastBackupTime;

  const AppSettings({
    required this.primaryCurrency,
    required this.currencySymbol,
    required this.currencyName,
    required this.availableBalance,
    required this.language,
    required this.isDarkMode,
    required this.masterNotifications,
    required this.financialAlerts,
    required this.inventoryAlerts,
    required this.debtReminders,
    required this.securityAlerts,
    required this.biometricEnabled,
    required this.lastBackupTime,
  });

  AppSettings copyWith({
    String? primaryCurrency,
    String? currencySymbol,
    String? currencyName,
    double? availableBalance,
    String? language,
    bool? isDarkMode,
    bool? masterNotifications,
    bool? financialAlerts,
    bool? inventoryAlerts,
    bool? debtReminders,
    bool? securityAlerts,
    bool? biometricEnabled,
    String? lastBackupTime,
  }) {
    return AppSettings(
      primaryCurrency: primaryCurrency ?? this.primaryCurrency,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      currencyName: currencyName ?? this.currencyName,
      availableBalance: availableBalance ?? this.availableBalance,
      language: language ?? this.language,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      masterNotifications: masterNotifications ?? this.masterNotifications,
      financialAlerts: financialAlerts ?? this.financialAlerts,
      inventoryAlerts: inventoryAlerts ?? this.inventoryAlerts,
      debtReminders: debtReminders ?? this.debtReminders,
      securityAlerts: securityAlerts ?? this.securityAlerts,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      lastBackupTime: lastBackupTime ?? this.lastBackupTime,
    );
  }

  @override
  List<Object?> get props => [
        primaryCurrency,
        currencySymbol,
        currencyName,
        availableBalance,
        language,
        isDarkMode,
        masterNotifications,
        financialAlerts,
        inventoryAlerts,
        debtReminders,
        securityAlerts,
        biometricEnabled,
        lastBackupTime,
      ];
}
