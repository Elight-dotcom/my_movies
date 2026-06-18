import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class FetchMovieDetail {
  final TmdbRepository repository;
  FetchMovieDetail(this.repository);

  Future<MovieDetail> call(int tmdbId) async {
    return await repository.fetchMovieDetail(tmdbId);
  }
}
