import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/business_entity.dart';
import '../entities/portfolio_summary.dart';

abstract class PortfolioRepository {
  Future<Either<Failure, PortfolioSummary>> getPortfolioSummary();
  Future<Either<Failure, List<BusinessEntity>>> getBusinessEntities();
  Future<Either<Failure, void>> addBusinessEntity(BusinessEntity entity);
  Future<Either<Failure, void>> deleteBusinessEntity(String id);
}
