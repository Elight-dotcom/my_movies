import 'package:my_movies/data/datasaources/auth_local_datasource.dart';
import 'package:my_movies/data/datasaources/tmdb_api_datasaource.dart';
import 'package:my_movies/domain/entities/user_profile.dart';
import 'package:my_movies/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final TmdbApiDatasaource apiDatasource;
  final AuthLocalDatasource localDatasource;

  AuthRepositoryImpl({
    required this.apiDatasource,
    required this.localDatasource,
  });

  @override
  Future<UserProfile> login({
    required String username,
    required String password,
  }) async {
    final requestToken = await apiDatasource.createRequestToken();

    final validatedToken = await apiDatasource.validateRequestToken(
      username: username,
      password: password,
      requestToken: requestToken,
    );

    final sessionId = await apiDatasource.createSession(validatedToken);

    final userProfile = await apiDatasource.fetchAccountDetails(sessionId);

    await localDatasource.saveSessionId(sessionId);
    await localDatasource.saveUserProfile(userProfile);

    return userProfile;
  }

  @override
  Future<UserProfile?> checkAuth() async {
    final sessionId = localDatasource.getSessionId();
    if (sessionId == null || sessionId.isEmpty) {
      return null;
    }

    try {
      final freshProfile = await apiDatasource.fetchAccountDetails(sessionId);
      await localDatasource.saveUserProfile(freshProfile);
      return freshProfile;
    } catch (e) {
      final cachedProfile = localDatasource.getCachedUserProfile();
      if (cachedProfile != null) {
        return cachedProfile;
      }
      await localDatasource.clearAuthData();
      return null;
    }
  }

  @override
  Future<void> logout() async {
    await localDatasource.clearAuthData();
  }
}
