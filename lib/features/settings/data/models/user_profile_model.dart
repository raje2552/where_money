import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.name,
    required super.email,
    required super.phone,
    required super.isVerified,
    required super.avatarUrl,
    required super.activeMode,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      name: json['name'] ?? 'طارق المنصور',
      email: json['email'] ?? 'tariq.mansoor@example.com',
      phone: json['phone'] ?? '+966 50 966 1904',
      isVerified: json['isVerified'] ?? true,
      avatarUrl: json['avatarUrl'] ?? '',
      activeMode: json['activeMode'] ?? 'personal',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'isVerified': isVerified,
      'avatarUrl': avatarUrl,
      'activeMode': activeMode,
    };
  }

  factory UserProfileModel.fromEntity(UserProfile profile) {
    return UserProfileModel(
      name: profile.name,
      email: profile.email,
      phone: profile.phone,
      isVerified: profile.isVerified,
      avatarUrl: profile.avatarUrl,
      activeMode: profile.activeMode,
    );
  }
}
