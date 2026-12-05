import 'package:equatable/equatable.dart';

class Customer extends Equatable {
  final String id;
  final String name;
  final String phone;
  final String email;
  final double totalPurchases;
  final String avatarInitials;

  const Customer({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.totalPurchases,
    required this.avatarInitials,
  });

  @override
  List<Object?> get props => [
        id,
        name,

        phone,
        email,
        totalPurchases,
        avatarInitials,
      ];
}
