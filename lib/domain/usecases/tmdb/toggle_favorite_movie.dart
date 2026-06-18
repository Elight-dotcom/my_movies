import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class ToggleFavoriteMovie {
  final TmdbRepository repository;
  ToggleFavoriteMovie(this.repository);

  Future<void> call({
    required int accountId,
    required String sessionId,
    required int mediaId,
    required bool isFavorite,
  }) async {
    await repository.toggleFavorite(
      accountId: accountId,
      sessionId: sessionId,
      mediaId: mediaId,
      isFavorite: isFavorite,
    );
  }
}
