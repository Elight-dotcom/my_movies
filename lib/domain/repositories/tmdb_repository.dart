import 'package:my_movies/domain/entities/movie_detail.dart';

abstract class TmdbRepository {
  Future<List<MovieDetail>> fetchTrendingMovies();
  Future<List<MovieDetail>> fetchPopularMovies();
  Future<List<MovieDetail>> fetchTopRatedMovies();
  Future<List<MovieDetail>> fetchUpcomingMovies();
}
