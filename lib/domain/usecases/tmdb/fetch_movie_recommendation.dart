import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class FetchMovieRecommendation {
  final TmdbRepository repository;
  FetchMovieRecommendation(this.repository);

  Future<List<MovieDetail>> call(int tmdbId) async {
    return await repository.fetchMovieRecommendation(tmdbId);
  }
}
