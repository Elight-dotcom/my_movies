import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class FetchFavoriteMovies {
  final TmdbRepository repository;
  FetchFavoriteMovies(this.repository);

  Future<List<MovieDetail>> call({
    required int accountId,
    required String sessionId,
  }) async {
    return await repository.fetchFavoriteMovies(
      accountId: accountId,
      sessionId: sessionId,
    );
  }
}
