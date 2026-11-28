import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/transaction_item.dart';
import '../repositories/transactions_repository.dart';

class GetTransactions implements UseCase<List<TransactionItem>, NoParams> {
  final TransactionsRepository repository;

  GetTransactions(this.repository);

  @override
  Future<Either<Failure, List<TransactionItem>>> call(NoParams params) async {
    return await repository.getTransactions();
  }
}
