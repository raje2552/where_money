import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/business_entity.dart';
import '../repositories/portfolio_repository.dart';

class AddBusinessEntity implements UseCase<void, BusinessEntity> {
  final PortfolioRepository repository;

  AddBusinessEntity(this.repository);

  @override
  Future<Either<Failure, void>> call(BusinessEntity entity) async {
    return await repository.addBusinessEntity(entity);
  }
}
