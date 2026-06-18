import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_event.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_state.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/injector.dart';
import 'package:my_movies/presentation/utils/typography.dart';
import 'package:my_movies/presentation/widgets/app_bar.dart';
import 'package:my_movies/presentation/widgets/tmdb/explore/movie_card.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  late final FavoriteBloc _favoriteBloc;

  @override
  void initState() {
    super.initState();
    _favoriteBloc = getIt<FavoriteBloc>()..add(FetchFavoritesListEvent());
  }

  @override
  void dispose() {
    _favoriteBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FavoriteBloc>.value(
      value: _favoriteBloc,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [const MAppBar(title: 'MY FAVORITES')];
        },
        body: BlocBuilder<FavoriteBloc, FavoriteState>(
          builder: (context, state) {
            if (state.isLoading && state.favoriteMovies.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(color: MColors.accent),
              );
            }

            if (state.errorMessage != null && state.favoriteMovies.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.redAccent,
                        size: 48,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.errorMessage!,
                        textAlign: TextAlign.center,
                        style: MTypography.bodyMedium.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MColors.accent,
                        ),
                        onPressed: () =>
                            _favoriteBloc.add(FetchFavoritesListEvent()),
                        child: const Text(
                          'Retry',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state.favoriteMovies.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border_rounded,
                      color: Colors.grey[800],
                      size: 72,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Your favorites list is empty',
                      style: MTypography.heading.copyWith(
                        color: Colors.grey,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Explore movies and tap the heart icon to save them here.',
                      style: MTypography.caption.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.favoriteMovies.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final movie = state.favoriteMovies[index];
                return MovieCard(
                  movie: movie,
                  onReturn: () {
                    _favoriteBloc.add(FetchFavoritesListEvent());
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
