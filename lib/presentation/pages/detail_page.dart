import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_event.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_state.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_bloc.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_event.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_state.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/injector.dart';
import 'package:my_movies/presentation/utils/typography.dart';
import 'package:my_movies/presentation/widgets/tmdb/detail/movie_cast_list.dart';
import 'package:my_movies/presentation/widgets/tmdb/detail/movie_header.dart';
import 'package:my_movies/presentation/widgets/tmdb/detail/movie_recommendation_grid.dart';

class DetailPage extends StatefulWidget {
  final String title;
  final int tmdbId;
  const DetailPage({super.key, required this.title, required this.tmdbId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late final TmdbBloc _detailBloc;
  late final FavoriteBloc _favoriteBloc;

  @override
  void initState() {
    super.initState();
    _detailBloc = getIt<TmdbBloc>()..add(FetchMovieDetailEvent(widget.tmdbId));
    _favoriteBloc = getIt<FavoriteBloc>()
      ..add(CheckIsFavoriteEvent(widget.tmdbId));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TmdbBloc>.value(value: _detailBloc),
        BlocProvider<FavoriteBloc>.value(value: _favoriteBloc),
      ],
      child: Scaffold(
        backgroundColor: MColors.background,
        body: BlocBuilder<TmdbBloc, TmdbState>(
          builder: (context, state) {
            if (state is TmdbLoading) {
              return Center(
                child: CircularProgressIndicator(color: MColors.accent),
              );
            }

            if (state is TmdbMovieDetailLoaded) {
              final movieDetail = state.movieDetail;

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 240,
                    pinned: true,
                    elevation: 0,
                    backgroundColor: MColors.background,
                    automaticallyImplyLeading: false,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            movieDetail.fullBackdropUrl,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            bottom: 12,
                            left: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Preview',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    titleSpacing: 0,
                    title: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BlocBuilder<FavoriteBloc, FavoriteState>(
                            builder: (context, state) {
                              final bool isFav =
                                  state.favoriteStatusMap[widget.tmdbId] ??
                                  false;

                              return MovieHeader(
                                movie: movieDetail,
                                isFavorite: isFav,
                                onFavoritePressed: () {
                                  _favoriteBloc.add(
                                    ToggleFavoriteStatusEvent(
                                      mediaId: widget.tmdbId,
                                      isFavorite: !isFav,
                                    ),
                                  );
                                },
                              );
                            },
                          ),

                          const SizedBox(height: 24),

                          Text(
                            'Prolog',
                            style: MTypography.heading.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            movieDetail.overview,
                            style: MTypography.bodyMedium.copyWith(
                              color: Colors.grey[400],
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 24),
                          MovieCastList(cast: movieDetail.cast),
                          const SizedBox(height: 24),
                          MovieRecommendationGrid(
                            recommendations: state.movieRecommendation,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }

            if (state is TmdbError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
