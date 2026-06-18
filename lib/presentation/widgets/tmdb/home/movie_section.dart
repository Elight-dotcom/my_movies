import 'package:flutter/material.dart';
import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/presentation/pages/movie_list_page.dart';
import 'package:my_movies/presentation/utils/typography.dart';
import 'package:my_movies/presentation/widgets/tmdb/home/movie_poster_card.dart';

class MovieSection extends StatelessWidget {
  final List<MovieDetail> movies;
  final String header;
  const MovieSection({super.key, required this.movies, required this.header});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Text(header, style: MTypography.heading),
              const Spacer(),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          MovieListPage(title: header, movies: movies),
                    ),
                  );
                },
                child: Text('See All', style: MTypography.captionAccent),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16.0),
        SizedBox(
          height: 180,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            scrollDirection: Axis.horizontal,
            itemCount: 7,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MoviePosterCard(
                imageUrl: movie.fullPosterUrl,
                tmdbId: movie.id,
                title: movie.title,
              );
            },
          ),
        ),
      ],
    );
  }
}
