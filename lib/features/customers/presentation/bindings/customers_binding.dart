import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../data/datasources/customers_local_data_source.dart';
import '../../data/repositories/customers_repository_impl.dart';
import '../../domain/repositories/customers_repository.dart';
import '../../domain/usecases/add_customer.dart';
import '../../domain/usecases/get_customers.dart';
import '../controllers/customers_controller.dart';

class CustomersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomersLocalDataSource>(
      () => CustomersLocalDataSourceImpl(storage: Get.find<GetStorage>()),
    );
    Get.lazyPut<CustomersRepository>(
      () => CustomersRepositoryImpl(localDataSource: Get.find()),
    );
    Get.lazyPut(() => GetCustomers(Get.find()));
    Get.lazyPut(() => AddCustomer(Get.find()));
    Get.put(
      CustomersController(
        getCustomersUseCase: Get.find(),
        addCustomerUseCase: Get.find(),
      ),
    );
  }
}
