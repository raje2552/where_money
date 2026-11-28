import 'package:get/get.dart';
import '../../data/datasources/portfolio_local_data_source.dart';
import '../../data/repositories/portfolio_repository_impl.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../../domain/usecases/add_business_entity.dart';
import '../../domain/usecases/delete_business_entity.dart';
import '../../domain/usecases/get_business_entities.dart';
import '../../domain/usecases/get_portfolio_overview.dart';
import '../controllers/portfolio_controller.dart';

class PortfolioBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PortfolioLocalDataSource>(() => PortfolioLocalDataSourceImpl());
    Get.lazyPut<PortfolioRepository>(() => PortfolioRepositoryImpl(localDataSource: Get.find()));
    Get.lazyPut(() => GetPortfolioOverview(Get.find()));
    Get.lazyPut(() => GetBusinessEntities(Get.find()));
    Get.lazyPut(() => AddBusinessEntity(Get.find()));
    Get.lazyPut(() => DeleteBusinessEntity(Get.find()));
    Get.put(
      PortfolioController(
        getPortfolioOverview: Get.find(),
        getBusinessEntities: Get.find(),
        addBusinessEntityUseCase: Get.find(),
        deleteBusinessEntityUseCase: Get.find(),
      ),
    );
  }
}
