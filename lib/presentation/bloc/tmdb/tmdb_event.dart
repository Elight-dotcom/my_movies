abstract class TmdbEvent {}

class FetchDashboardEvent extends TmdbEvent {}

class FetchMovieDetailEvent extends TmdbEvent {
  final int tmdbId;

  FetchMovieDetailEvent(this.tmdbId);
}

class FetchExploreEvent extends TmdbEvent {
  final String? query;

  FetchExploreEvent(this.query);
}
