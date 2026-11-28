import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String name;
  final String email;
  final String phone;
  final bool isVerified;
  final String avatarUrl;
  final String activeMode; // 'personal' or 'store'

  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.isVerified,
    required this.avatarUrl,
    required this.activeMode,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    bool? isVerified,
    String? avatarUrl,
    String? activeMode,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      isVerified: isVerified ?? this.isVerified,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      activeMode: activeMode ?? this.activeMode,
    );
  }

  @override
  List<Object?> get props => [name, email, phone, isVerified, avatarUrl, activeMode];
}
