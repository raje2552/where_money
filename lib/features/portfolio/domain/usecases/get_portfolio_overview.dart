import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/portfolio_summary.dart';
import '../repositories/portfolio_repository.dart';

class GetPortfolioOverview implements UseCase<PortfolioSummary, NoParams> {
  final PortfolioRepository repository;

  GetPortfolioOverview(this.repository);

  @override
  Future<Either<Failure, PortfolioSummary>> call(NoParams params) async {
    return await repository.getPortfolioSummary();
  }
}
