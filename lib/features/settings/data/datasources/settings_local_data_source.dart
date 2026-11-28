import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import '../../../../core/error/exceptions.dart';
import '../models/app_settings_model.dart';
import '../models/user_profile_model.dart';

abstract class SettingsLocalDataSource {
  Future<AppSettingsModel> getAppSettings();
  Future<UserProfileModel> getUserProfile();
  Future<void> saveAppSettings(AppSettingsModel settings);
  Future<void> saveUserProfile(UserProfileModel profile);
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final GetStorage storage;
  static const String settingsKey = 'APP_SETTINGS_KEY';
  static const String profileKey = 'USER_PROFILE_KEY';

  SettingsLocalDataSourceImpl({required this.storage});

  @override
  Future<AppSettingsModel> getAppSettings() async {
    try {
      final jsonString = storage.read<String>(settingsKey);
      if (jsonString != null) {
        return AppSettingsModel.fromJson(json.decode(jsonString));
      }
      return const AppSettingsModel(
        primaryCurrency: 'SAR',
        currencySymbol: 'ر.س',
        currencyName: 'الريال السعودي',
        availableBalance: 42850.00,
        language: 'ar',
        isDarkMode: false,
        masterNotifications: true,
        financialAlerts: true,
        inventoryAlerts: true,
        debtReminders: true,
        securityAlerts: true,
        biometricEnabled: true,
        lastBackupTime: 'اليوم، 09:30 ص',
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<UserProfileModel> getUserProfile() async {
    try {
      final jsonString = storage.read<String>(profileKey);
      if (jsonString != null) {
        return UserProfileModel.fromJson(json.decode(jsonString));
      }
      return const UserProfileModel(
        name: 'طارق المنصور',
        email: 'tariq.mansoor@example.com',
        phone: '+966 50 966 1904',
        isVerified: true,
        avatarUrl: '',
        activeMode: 'personal',
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> saveAppSettings(AppSettingsModel settings) async {
    try {
      await storage.write(settingsKey, json.encode(settings.toJson()));
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> saveUserProfile(UserProfileModel profile) async {
    try {
      await storage.write(profileKey, json.encode(profile.toJson()));
    } catch (e) {
      throw CacheException();
    }
  }
}
