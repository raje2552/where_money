import '../../domain/entities/business_entity.dart';

class BusinessEntityModel extends BusinessEntity {
  const BusinessEntityModel({
    required super.id,
    required super.name,
    required super.commercialRegister,
    required super.location,
    required super.monthlyRevenue,
    required super.revenueGrowth,
    required super.netProfit,
    required super.profitMargin,
    required super.bankLiquidity,
    required super.bankName,
    required super.statusText,
    required super.isOnlineConnected,
    required super.notices,
    required super.actionText,
    required super.diversificationPercentage,
  });

  factory BusinessEntityModel.fromJson(Map<String, dynamic> json) {
    return BusinessEntityModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      commercialRegister: json['commercialRegister'] ?? '',
      location: json['location'] ?? '',
      monthlyRevenue: (json['monthlyRevenue'] as num?)?.toDouble() ?? 0.0,
      revenueGrowth: (json['revenueGrowth'] as num?)?.toDouble() ?? 0.0,
      netProfit: (json['netProfit'] as num?)?.toDouble() ?? 0.0,
      profitMargin: (json['profitMargin'] as num?)?.toDouble() ?? 0.0,
      bankLiquidity: (json['bankLiquidity'] as num?)?.toDouble() ?? 0.0,
      bankName: json['bankName'] ?? '',
      statusText: json['statusText'] ?? '',
      isOnlineConnected: json['isOnlineConnected'] ?? false,
      notices: json['notices'] != null ? List<String>.from(json['notices']) : [],
      actionText: json['actionText'] ?? '',
      diversificationPercentage: (json['diversificationPercentage'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'commercialRegister': commercialRegister,
      'location': location,
      'monthlyRevenue': monthlyRevenue,
      'revenueGrowth': revenueGrowth,
      'netProfit': netProfit,
      'profitMargin': profitMargin,
      'bankLiquidity': bankLiquidity,
      'bankName': bankName,
      'statusText': statusText,
      'isOnlineConnected': isOnlineConnected,
      'notices': notices,
      'actionText': actionText,
      'diversificationPercentage': diversificationPercentage,
    };
  }
}
