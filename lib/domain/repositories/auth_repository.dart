import 'package:my_movies/domain/entities/user_profile.dart';

abstract class AuthRepository {
  Future<UserProfile> login({
    required String username,
    required String password,
  });
  Future<UserProfile?> checkAuth();
  Future<void> logout();
}
