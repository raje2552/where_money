import 'package:get/get.dart';
import '../../data/datasources/transactions_local_data_source.dart';
import '../../data/repositories/transactions_repository_impl.dart';
import '../../domain/repositories/transactions_repository.dart';
import '../../domain/usecases/get_transactions.dart';
import '../controllers/transactions_controller.dart';

class TransactionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransactionsLocalDataSource>(() => TransactionsLocalDataSourceImpl());
    Get.lazyPut<TransactionsRepository>(() => TransactionsRepositoryImpl(localDataSource: Get.find()));
    Get.lazyPut(() => GetTransactions(Get.find()));
    Get.put(TransactionsController(getTransactionsUseCase: Get.find()));
  }
}
