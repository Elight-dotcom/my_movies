import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/data/datasaources/auth_local_datasource.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_favorite_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_movie_detail.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_movie_recommendation.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_popular_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_search_movies.dart';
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
  final FetchMovieDetail fetchMovieDetail;
  final FetchMovieRecommendation fetchMovieRecommendation;
  final FetchSearchMovies fetchSearchMovies;
  final FetchFavoriteMovies fetchFavoriteMovies;
  final AuthLocalDatasource authLocalDatasource;

  TmdbBloc({
    required this.fetchTrendingMovies,
    required this.fetchPopularMovies,
    required this.fetchTopRatedMovies,
    required this.fetchUpcomingMovies,
    required this.fetchMovieDetail,
    required this.fetchMovieRecommendation,
    required this.fetchSearchMovies,
    required this.fetchFavoriteMovies,
    required this.authLocalDatasource,
  }) : super(TmdbInitial()) {
    on<FetchDashboardEvent>(_onFetchTrendingMovies);
    on<FetchMovieDetailEvent>(_onFetchMovieDetail);
    on<FetchExploreEvent>(_onFetchExplore);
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
        TmdbDashboardLoaded(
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

  Future<void> _onFetchMovieDetail(
    FetchMovieDetailEvent event,
    Emitter<TmdbState> emit,
  ) async {
    emit(TmdbLoading());
    try {
      final movieDetail = await fetchMovieDetail(event.tmdbId);
      final movieRecommendation = await fetchMovieRecommendation(event.tmdbId);
      emit(TmdbMovieDetailLoaded(movieDetail, movieRecommendation));
    } catch (e) {
      emit(TmdbError('Failed to fetch movie detail: $e'));
    }
  }

  Future<void> _onFetchExplore(
    FetchExploreEvent event,
    Emitter<TmdbState> emit,
  ) async {
    emit(TmdbLoading());
    try {
      if (event.query != null && event.query!.trim().isNotEmpty) {
        final movies = await fetchSearchMovies(event.query!);
        emit(TmdbExploreLoaded(movies));
      } else {
        List<int> movieIdsToRandom = [
          670,
          155,
          671,
          120,
          603,
          11,
          550,
          121,
          122,
        ];

        final sessionId = authLocalDatasource.getSessionId();
        final user = authLocalDatasource.getCachedUserProfile();

        if (sessionId != null && user != null) {
          try {
            final favoriteMovies = await fetchFavoriteMovies(
              accountId: user.id,
              sessionId: sessionId,
            );

            if (favoriteMovies.isNotEmpty) {
              movieIdsToRandom = favoriteMovies
                  .map((movie) => movie.id)
                  .toList();
              debugPrint('Using user favorite movies for exploration seed.');
            }
          } catch (favError) {
            debugPrint(
              'Failed to fetch favorites, falling back to default list: $favError',
            );
          }
        }

        final int randomTmdbId =
            movieIdsToRandom[Random().nextInt(movieIdsToRandom.length)];

        final movies = await fetchMovieRecommendation(randomTmdbId);

        debugPrint('randomTmdbId chosen: $randomTmdbId');
        debugPrint('movies recommendation count: ${movies.length}');

        emit(TmdbExploreLoaded(movies));
      }
    } catch (e) {
      emit(TmdbError('Failed to fetch movies: $e'));
    }
  }
}
