import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class FetchPopularMovies {
  final TmdbRepository repository;

  FetchPopularMovies(this.repository);

  Future<List<MovieDetail>> call() async {
    return await repository.fetchPopularMovies();
  }
}
