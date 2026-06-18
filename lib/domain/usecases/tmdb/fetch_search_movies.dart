import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class FetchSearchMovies {
  final TmdbRepository repository;
  FetchSearchMovies(this.repository);

  Future<List<MovieDetail>> call(String query) async {
    return await repository.fetchSearchMovies(query);
  }
}
