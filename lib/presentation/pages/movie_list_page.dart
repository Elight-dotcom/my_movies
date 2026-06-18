import 'package:flutter/material.dart';
import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/widgets/app_bar.dart';
import 'package:my_movies/presentation/widgets/tmdb/home/movie_poster_card.dart';

class MovieListPage extends StatelessWidget {
  final String title;
  final List<MovieDetail> movies;

  const MovieListPage({super.key, required this.title, required this.movies});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MColors.background,
      body: CustomScrollView(
        slivers: [
          MAppBar(title: title),

          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 16.0,
            ),
            sliver: movies.isEmpty
                ? const SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        'No movies found',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  )
                : SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 2 / 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final movie = movies[index];
                      return MoviePosterCard(
                        imageUrl: movie.fullPosterUrl,
                        tmdbId: movie.id,
                        title: movie.title,
                      );
                    }, childCount: movies.length),
                  ),
          ),
        ],
      ),
    );
  }
}
