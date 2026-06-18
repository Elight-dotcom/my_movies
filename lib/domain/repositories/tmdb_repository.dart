import 'package:my_movies/domain/entities/movie_detail.dart';

abstract class TmdbRepository {
  Future<List<MovieDetail>> fetchTrendingMovies();
  Future<List<MovieDetail>> fetchPopularMovies();
  Future<List<MovieDetail>> fetchTopRatedMovies();
  Future<List<MovieDetail>> fetchUpcomingMovies();
  Future<MovieDetail> fetchMovieDetail(int tmdbId);
  Future<List<MovieDetail>> fetchMovieRecommendation(int tmdbId);
  Future<List<MovieDetail>> fetchSearchMovies(String query);
  Future<List<MovieDetail>> fetchFavoriteMovies({
    required int accountId,
    required String sessionId,
  });
  Future<void> toggleFavorite({
    required int accountId,
    required String sessionId,
    required int mediaId,
    required bool isFavorite,
  });
  Future<bool> fetchMovieAccountState(int movieId, String sessionId);
}
