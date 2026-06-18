import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class FetchMovieAccountState {
  final TmdbRepository repository;
  FetchMovieAccountState(this.repository);

  Future<bool> execute(int movieId, String sessionId) {
    return repository.fetchMovieAccountState(movieId, sessionId);
  }
}
