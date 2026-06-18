import 'package:my_movies/domain/entities/user_profile.dart';
import 'package:my_movies/domain/repositories/auth_repository.dart';

class CheckAuthUsecase {
  final AuthRepository repository;
  CheckAuthUsecase(this.repository);

  Future<UserProfile?> call() async {
    return await repository.checkAuth();
  }
}
