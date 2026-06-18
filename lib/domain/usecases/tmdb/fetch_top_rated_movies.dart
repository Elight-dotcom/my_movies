import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class FetchTopRatedMovies {
  final TmdbRepository repository;

  FetchTopRatedMovies(this.repository);

  Future<List<MovieDetail>> call() async {
    return await repository.fetchTopRatedMovies();
  }
}
