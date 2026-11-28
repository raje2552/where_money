import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/app_settings.dart';
import '../entities/user_profile.dart';

abstract class SettingsRepository {
  Future<Either<Failure, AppSettings>> getAppSettings();
  Future<Either<Failure, UserProfile>> getUserProfile();
  Future<Either<Failure, void>> saveAppSettings(AppSettings settings);
  Future<Either<Failure, void>> saveUserProfile(UserProfile profile);
}
