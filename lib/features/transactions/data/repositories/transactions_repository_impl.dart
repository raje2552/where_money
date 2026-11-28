import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/transaction_item.dart';
import '../../domain/repositories/transactions_repository.dart';
import '../datasources/transactions_local_data_source.dart';

class TransactionsRepositoryImpl implements TransactionsRepository {
  final TransactionsLocalDataSource localDataSource;

  TransactionsRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<TransactionItem>>> getTransactions() async {
    try {
      final models = await localDataSource.getTransactions();
      return Right(models);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
