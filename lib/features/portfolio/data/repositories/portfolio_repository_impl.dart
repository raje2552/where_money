import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/business_entity.dart';
import '../../domain/entities/portfolio_summary.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../datasources/portfolio_local_data_source.dart';
import '../models/business_entity_model.dart';

class PortfolioRepositoryImpl implements PortfolioRepository {
  final PortfolioLocalDataSource localDataSource;

  PortfolioRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, PortfolioSummary>> getPortfolioSummary() async {
    try {
      final summary = await localDataSource.getPortfolioSummary();
      return Right(summary);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<BusinessEntity>>> getBusinessEntities() async {
    try {
      final entities = await localDataSource.getBusinessEntities();
      return Right(entities);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addBusinessEntity(BusinessEntity entity) async {
    try {
      final model = BusinessEntityModel(
        id: entity.id,
        name: entity.name,
        commercialRegister: entity.commercialRegister,
        location: entity.location,
        monthlyRevenue: entity.monthlyRevenue,
        revenueGrowth: entity.revenueGrowth,
        netProfit: entity.netProfit,
        profitMargin: entity.profitMargin,
        bankLiquidity: entity.bankLiquidity,
        bankName: entity.bankName,
        statusText: entity.statusText,
        isOnlineConnected: entity.isOnlineConnected,
        notices: entity.notices,
        actionText: entity.actionText,
        diversificationPercentage: entity.diversificationPercentage,
      );
      await localDataSource.addBusinessEntity(model);
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteBusinessEntity(String id) async {
    try {
      await localDataSource.deleteBusinessEntity(id);
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
