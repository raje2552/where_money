import 'package:equatable/equatable.dart';

class BusinessEntity extends Equatable {
  final String id;
  final String name;
  final String commercialRegister;
  final String location;
  final double monthlyRevenue;
  final double revenueGrowth;
  final double netProfit;
  final double profitMargin;
  final double bankLiquidity;
  final String bankName;
  final String statusText;
  final bool isOnlineConnected;
  final List<String> notices;
  final String actionText;
  final double diversificationPercentage;

  const BusinessEntity({
    required this.id,
    required this.name,
    required this.commercialRegister,
    required this.location,
    required this.monthlyRevenue,
    required this.revenueGrowth,
    required this.netProfit,
    required this.profitMargin,
    required this.bankLiquidity,
    required this.bankName,
    required this.statusText,
    required this.isOnlineConnected,
    required this.notices,
    required this.actionText,
    required this.diversificationPercentage,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        commercialRegister,
        location,
        monthlyRevenue,
        revenueGrowth,
        netProfit,
        profitMargin,
        bankLiquidity,
        bankName,
        statusText,
        isOnlineConnected,
        notices,
        actionText,
        diversificationPercentage,
      ];
}
