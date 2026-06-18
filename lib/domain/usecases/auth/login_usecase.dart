import 'package:my_movies/domain/entities/user_profile.dart';
import 'package:my_movies/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;
  LoginUsecase(this.repository);

  Future<UserProfile> call({
    required String username,
    required String password,
  }) async {
    return await repository.login(username: username, password: password);
  }
}
