import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/business_entity.dart';
import '../repositories/portfolio_repository.dart';

class GetBusinessEntities implements UseCase<List<BusinessEntity>, NoParams> {
  final PortfolioRepository repository;

  GetBusinessEntities(this.repository);

  @override
  Future<Either<Failure, List<BusinessEntity>>> call(NoParams params) async {
    return await repository.getBusinessEntities();
  }
}
