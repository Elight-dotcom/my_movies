import 'package:my_movies/domain/entities/movie_detail.dart';

abstract class TmdbState {}

class TmdbInitial extends TmdbState {}

class TmdbLoading extends TmdbState {}

class TmdbLoaded extends TmdbState {
  final List<MovieDetail> trendingMovies;
  final List<MovieDetail> popularMovies;
  final List<MovieDetail> topRatedMovies;
  final List<MovieDetail> upcomingMovies;

  TmdbLoaded(
    this.trendingMovies,
    this.popularMovies,
    this.topRatedMovies,
    this.upcomingMovies,
  );
}

class TmdbError extends TmdbState {
  final String message;

  TmdbError(this.message);
}
