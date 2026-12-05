import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/customer.dart';
import '../../domain/repositories/customers_repository.dart';
import '../datasources/customers_local_data_source.dart';
import '../models/customer_model.dart';

class CustomersRepositoryImpl implements CustomersRepository {
  final CustomersLocalDataSource localDataSource;

  CustomersRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Customer>>> getCustomers() async {
    try {
      final models = await localDataSource.getCustomers();
      return Right(models);
    } catch (e) {
      return Left(CacheFailure('فشل في تحميل قائمة العملاء: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> addCustomer(Customer customer) async {
    try {
      final model = CustomerModel.fromEntity(customer);
      await localDataSource.addCustomer(model);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('فشل في إضافة العميل: $e'));
    }
  }
}
