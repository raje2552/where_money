import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/transaction_item.dart';

abstract class TransactionsRepository {
  Future<Either<Failure, List<TransactionItem>>> getTransactions();
}
