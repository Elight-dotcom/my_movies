import 'package:my_movies/domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  UserProfileModel({
    required super.id,
    required super.username,
    required super.name,
    super.avatarPath,
    super.gravatarHash,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    final avatar = json['avatar'] as Map<String, dynamic>?;
    final tmdb = avatar?['tmdb'] as Map<String, dynamic>?;
    final gravatar = avatar?['gravatar'] as Map<String, dynamic>?;

    return UserProfileModel(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      avatarPath: tmdb?['avatar_path'],
      gravatarHash: gravatar?['hash'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'name': name,
      'avatar': {
        'tmdb': {'avatar_path': avatarPath},
        'gravatar': {'hash': gravatarHash},
      },
    };
  }
}
