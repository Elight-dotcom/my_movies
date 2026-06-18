import 'package:my_movies/domain/entities/movie_detail.dart';

class FavoriteState {
  final bool isLoading;
  final List<MovieDetail> favoriteMovies;
  final Map<int, bool> favoriteStatusMap;
  final String? errorMessage;
  final String? successMessage;
  final bool isFavorite;

  FavoriteState({
    this.isLoading = false,
    this.favoriteMovies = const [],
    this.favoriteStatusMap = const {},
    this.errorMessage,
    this.successMessage,
    this.isFavorite = false,
  });

  FavoriteState copyWith({
    bool? isLoading,
    List<MovieDetail>? favoriteMovies,
    Map<int, bool>? favoriteStatusMap,
    String? errorMessage,
    String? successMessage,
  }) {
    return FavoriteState(
      isLoading: isLoading ?? this.isLoading,
      favoriteMovies: favoriteMovies ?? this.favoriteMovies,
      favoriteStatusMap: favoriteStatusMap ?? this.favoriteStatusMap,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}
