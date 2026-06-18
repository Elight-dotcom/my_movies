abstract class FavoriteEvent {}

class FetchFavoritesListEvent extends FavoriteEvent {}

class ToggleFavoriteStatusEvent extends FavoriteEvent {
  final int mediaId;
  final bool isFavorite;

  ToggleFavoriteStatusEvent({required this.mediaId, required this.isFavorite});
}

class CheckIsFavoriteEvent extends FavoriteEvent {
  final int mediaId;

  CheckIsFavoriteEvent(this.mediaId);
}
