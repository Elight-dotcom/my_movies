import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/data/datasaources/auth_local_datasource.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_favorite_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_movie_account_state.dart';
import 'package:my_movies/domain/usecases/tmdb/toggle_favorite_movie.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_event.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FetchFavoriteMovies fetchFavoriteMovies;
  final ToggleFavoriteMovie toggleFavoriteMovie;
  final FetchMovieAccountState fetchMovieAccountState;
  final AuthLocalDatasource authLocalDatasource;

  FavoriteBloc({
    required this.fetchFavoriteMovies,
    required this.toggleFavoriteMovie,
    required this.fetchMovieAccountState,
    required this.authLocalDatasource,
  }) : super(FavoriteState()) {
    on<FetchFavoritesListEvent>(_onFetchFavoritesList);
    on<ToggleFavoriteStatusEvent>(_onToggleFavoriteStatus);
    on<CheckIsFavoriteEvent>(_onCheckIsFavorite);
  }

  Future<void> _onFetchFavoritesList(
    FetchFavoritesListEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    final sessionId = authLocalDatasource.getSessionId();
    final user = authLocalDatasource.getCachedUserProfile();
    if (sessionId == null || user == null) {
      emit(state.copyWith(errorMessage: 'User not authenticated'));
      return;
    }

    emit(
      state.copyWith(isLoading: true, errorMessage: null, successMessage: null),
    );
    try {
      final favorites = await fetchFavoriteMovies(
        accountId: user.id,
        sessionId: sessionId,
      );

      final newStatusMap = Map<int, bool>.from(state.favoriteStatusMap);
      for (final movie in favorites) {
        newStatusMap[movie.id] = true;
      }

      emit(
        state.copyWith(
          isLoading: false,
          favoriteMovies: favorites,
          favoriteStatusMap: newStatusMap,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to fetch favorites: $e',
        ),
      );
    }
  }

  Future<void> _onToggleFavoriteStatus(
    ToggleFavoriteStatusEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    final sessionId = authLocalDatasource.getSessionId();
    final user = authLocalDatasource.getCachedUserProfile();
    if (sessionId == null || user == null) {
      emit(state.copyWith(errorMessage: 'User not authenticated'));
      return;
    }

    final oldStatusMap = state.favoriteStatusMap;
    final newStatusMap = Map<int, bool>.from(oldStatusMap);
    newStatusMap[event.mediaId] = event.isFavorite;

    emit(
      state.copyWith(
        favoriteStatusMap: newStatusMap,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      await toggleFavoriteMovie(
        accountId: user.id,
        sessionId: sessionId,
        mediaId: event.mediaId,
        isFavorite: event.isFavorite,
      );

      final updatedList = List.of(state.favoriteMovies);
      if (event.isFavorite) {
        add(FetchFavoritesListEvent());
      } else {
        updatedList.removeWhere((movie) => movie.id == event.mediaId);
        emit(
          state.copyWith(
            favoriteMovies: updatedList,
            successMessage: 'Removed from favorites',
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          favoriteStatusMap: oldStatusMap,
          errorMessage: 'Failed to update favorite status: $e',
        ),
      );
    }
  }

  Future<void> _onCheckIsFavorite(
    CheckIsFavoriteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    final sessionId = authLocalDatasource.getSessionId();
    if (sessionId == null) return;

    try {
      final bool isFavoriteFromServer = await fetchMovieAccountState.execute(
        event.mediaId,
        sessionId,
      );
      final newStatusMap = Map<int, bool>.from(state.favoriteStatusMap);
      newStatusMap[event.mediaId] = isFavoriteFromServer;

      emit(state.copyWith(favoriteStatusMap: newStatusMap));
    } catch (e) {
      emit(
        state.copyWith(
          favoriteStatusMap: state.favoriteStatusMap,
          errorMessage: 'Failed to update favorite status: $e',
        ),
      );
    }
  }
}
