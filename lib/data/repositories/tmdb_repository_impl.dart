import 'package:my_movies/data/datasaources/tmdb_api_datasaource.dart';
import 'package:my_movies/data/models/movie_detail_model.dart';
import 'package:my_movies/domain/repositories/tmdb_repository.dart';

class TmdbRepositoryImpl implements TmdbRepository {
  final TmdbApiDatasaource apiDatasource;
  TmdbRepositoryImpl(this.apiDatasource);

  @override
  Future<List<MovieDetailModel>> fetchTrendingMovies() {
    return apiDatasource.fetchTrendingMovies();
  }

  @override
  Future<List<MovieDetailModel>> fetchPopularMovies() {
    return apiDatasource.fetchPopularMovies();
  }

  @override
  Future<List<MovieDetailModel>> fetchTopRatedMovies() {
    return apiDatasource.fetchTopRatedMovies();
  }

  @override
  Future<List<MovieDetailModel>> fetchUpcomingMovies() {
    return apiDatasource.fetchUpcomingMovies();
  }

  @override
  Future<MovieDetailModel> fetchMovieDetail(int tmdbId) {
    return apiDatasource.fetchMovieDetail(tmdbId);
  }

  @override
  Future<List<MovieDetailModel>> fetchMovieRecommendation(int tmdbId) {
    return apiDatasource.fetchMovieRecommendation(tmdbId);
  }

  @override
  Future<List<MovieDetailModel>> fetchSearchMovies(String query) {
    return apiDatasource.fetchSearchMovies(query);
  }

  @override
  Future<List<MovieDetailModel>> fetchFavoriteMovies({
    required int accountId,
    required String sessionId,
  }) {
    return apiDatasource.fetchFavoriteMovies(
      accountId: accountId,
      sessionId: sessionId,
    );
  }

  @override
  Future<void> toggleFavorite({
    required int accountId,
    required String sessionId,
    required int mediaId,
    required bool isFavorite,
  }) {
    return apiDatasource.toggleFavorite(
      accountId: accountId,
      sessionId: sessionId,
      mediaId: mediaId,
      isFavorite: isFavorite,
    );
  }

  @override
  Future<bool> fetchMovieAccountState(int movieId, String sessionId) {
    return apiDatasource.fetchMovieAccountState(movieId, sessionId);
  }
}
