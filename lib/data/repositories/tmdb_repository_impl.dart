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
}
