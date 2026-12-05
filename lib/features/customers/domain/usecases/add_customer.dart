import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/customer.dart';
import '../repositories/customers_repository.dart';

class AddCustomer implements UseCase<void, Customer> {
  final CustomersRepository repository;

  AddCustomer(this.repository);

  @override
  Future<Either<Failure, void>> call(Customer customer) {
    return repository.addCustomer(customer);
  }
}
