import 'package:equatable/equatable.dart';

class PortfolioSummary extends Equatable {
  final String portfolioName;
  final String ownerName;
  final String subtitle;
  final double totalRevenue;
  final double revenueGrowthPercentage;
  final double distributableProfit;
  final double profitMarginPercentage;
  final double availableLiquidity;
  final int bankAccountsCount;

  const PortfolioSummary({
    required this.portfolioName,
    required this.ownerName,
    required this.subtitle,
    required this.totalRevenue,
    required this.revenueGrowthPercentage,
    required this.distributableProfit,
    required this.profitMarginPercentage,
    required this.availableLiquidity,
    required this.bankAccountsCount,
  });

  @override
  List<Object?> get props => [
        portfolioName,
        ownerName,
        subtitle,
        totalRevenue,
        revenueGrowthPercentage,
        distributableProfit,
        profitMarginPercentage,
        availableLiquidity,
        bankAccountsCount,
      ];
}
