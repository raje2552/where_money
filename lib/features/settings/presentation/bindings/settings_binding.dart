import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../data/datasources/settings_local_data_source.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/usecases/get_app_settings.dart';
import '../../domain/usecases/update_app_settings.dart';
import '../controllers/settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsLocalDataSource>(
      () => SettingsLocalDataSourceImpl(storage: Get.find<GetStorage>()),
    );
    Get.lazyPut<SettingsRepository>(
      () => SettingsRepositoryImpl(localDataSource: Get.find()),
    );
    Get.lazyPut(() => GetAppSettings(Get.find()));
    Get.lazyPut(() => UpdateAppSettings(Get.find()));
    Get.put(
      SettingsController(
        getAppSettingsUseCase: Get.find(),
        updateAppSettingsUseCase: Get.find(),
      ),
    );
  }
}
