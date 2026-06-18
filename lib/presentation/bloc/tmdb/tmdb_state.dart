import 'package:my_movies/domain/entities/movie_detail.dart';

abstract class TmdbState {}

class TmdbInitial extends TmdbState {}

class TmdbLoading extends TmdbState {}

class TmdbDashboardLoaded extends TmdbState {
  final List<MovieDetail> trendingMovies;
  final List<MovieDetail> popularMovies;
  final List<MovieDetail> topRatedMovies;
  final List<MovieDetail> upcomingMovies;

  TmdbDashboardLoaded(
    this.trendingMovies,
    this.popularMovies,
    this.topRatedMovies,
    this.upcomingMovies,
  );
}

class TmdbMovieDetailLoaded extends TmdbState {
  final MovieDetail movieDetail;
  final List<MovieDetail> movieRecommendation;

  TmdbMovieDetailLoaded(this.movieDetail, this.movieRecommendation);
}

class TmdbExploreLoaded extends TmdbState {
  final List<MovieDetail> movies;

  TmdbExploreLoaded(this.movies);
}

class TmdbError extends TmdbState {
  final String message;

  TmdbError(this.message);
}
