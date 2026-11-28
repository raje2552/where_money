import '../../domain/entities/portfolio_summary.dart';

class PortfolioSummaryModel extends PortfolioSummary {
  const PortfolioSummaryModel({
    required super.portfolioName,
    required super.ownerName,
    required super.subtitle,
    required super.totalRevenue,
    required super.revenueGrowthPercentage,
    required super.distributableProfit,
    required super.profitMarginPercentage,
    required super.availableLiquidity,
    required super.bankAccountsCount,
  });

  factory PortfolioSummaryModel.fromJson(Map<String, dynamic> json) {
    return PortfolioSummaryModel(
      portfolioName: json['portfolioName'] ?? 'محفظة طارق المنصور الاستثمارية',
      ownerName: json['ownerName'] ?? 'طارق المنصور',
      subtitle: json['subtitle'] ?? '٤ كيانات تجارية مستقلة نشطة تحت إدارة موحدة',
      totalRevenue: (json['totalRevenue'] as num?)?.toDouble() ?? 0.0,
      revenueGrowthPercentage: (json['revenueGrowthPercentage'] as num?)?.toDouble() ?? 0.0,
      distributableProfit: (json['distributableProfit'] as num?)?.toDouble() ?? 0.0,
      profitMarginPercentage: (json['profitMarginPercentage'] as num?)?.toDouble() ?? 0.0,
      availableLiquidity: (json['availableLiquidity'] as num?)?.toDouble() ?? 0.0,
      bankAccountsCount: json['bankAccountsCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'portfolioName': portfolioName,
      'ownerName': ownerName,
      'subtitle': subtitle,
      'totalRevenue': totalRevenue,
      'revenueGrowthPercentage': revenueGrowthPercentage,
      'distributableProfit': distributableProfit,
      'profitMarginPercentage': profitMarginPercentage,
      'availableLiquidity': availableLiquidity,
      'bankAccountsCount': bankAccountsCount,
    };
  }
}
