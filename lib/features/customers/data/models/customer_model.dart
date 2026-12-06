import '../../domain/entities/customer.dart';

class CustomerModel extends Customer {
  const CustomerModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.email,
    required super.totalPurchases,
    required super.avatarInitials,
    super.contactType = 'customer',
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String? ?? '',
      totalPurchases: (json['totalPurchases'] as num?)?.toDouble() ?? 0.0,
      avatarInitials: json['avatarInitials'] as String? ?? 'ع',
      contactType: json['contactType'] as String? ?? 'customer',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'totalPurchases': totalPurchases,
      'avatarInitials': avatarInitials,
      'contactType': contactType,
    };
  }

  factory CustomerModel.fromEntity(Customer entity) {
    return CustomerModel(
      id: entity.id,
      name: entity.name,
      phone: entity.phone,
      email: entity.email,
      totalPurchases: entity.totalPurchases,
      avatarInitials: entity.avatarInitials,
      contactType: entity.contactType,
    );
  }
}
