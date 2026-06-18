import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_popular_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_top_rated_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_trending_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_upcoming_movies.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_event.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_state.dart';

class TmdbBloc extends Bloc<TmdbEvent, TmdbState> {
  final FetchTrendingMovies fetchTrendingMovies;
  final FetchPopularMovies fetchPopularMovies;
  final FetchTopRatedMovies fetchTopRatedMovies;
  final FetchUpcomingMovies fetchUpcomingMovies;

  TmdbBloc({
    required this.fetchTrendingMovies,
    required this.fetchPopularMovies,
    required this.fetchTopRatedMovies,
    required this.fetchUpcomingMovies,
  }) : super(TmdbInitial()) {
    on<FetchDashboardEvent>(_onFetchTrendingMovies);
  }

  Future<void> _onFetchTrendingMovies(
    FetchDashboardEvent event,
    Emitter<TmdbState> emit,
  ) async {
    emit(TmdbLoading());
    try {
      final trendingMovies = await fetchTrendingMovies();
      final popularMovies = await fetchPopularMovies();
      final topRatedMovies = await fetchTopRatedMovies();
      final upcomingMovies = await fetchUpcomingMovies();
      emit(
        TmdbLoaded(
          trendingMovies,
          popularMovies,
          topRatedMovies,
          upcomingMovies,
        ),
      );
    } catch (e) {
      emit(TmdbError('Failed to fetch trending movies: $e'));
    }
  }
}
