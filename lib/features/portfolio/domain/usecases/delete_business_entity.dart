import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/portfolio_repository.dart';

class DeleteBusinessEntity implements UseCase<void, String> {
  final PortfolioRepository repository;

  DeleteBusinessEntity(this.repository);

  @override
  Future<Either<Failure, void>> call(String id) async {
    return await repository.deleteBusinessEntity(id);
  }
}
