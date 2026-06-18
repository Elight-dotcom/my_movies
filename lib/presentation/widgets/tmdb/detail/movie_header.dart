import 'package:flutter/material.dart';
import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/typography.dart';

class MovieHeader extends StatelessWidget {
  final MovieDetail movie;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;
  const MovieHeader({
    super.key,
    required this.movie,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  String _formatRunTime(int runTime) {
    final int hours = runTime ~/ 60;
    final int minutes = runTime % 60;

    final String durationText = hours > 0
        ? '${hours}h ${minutes}m'
        : '${minutes}m';

    return durationText;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                movie.title,
                style: MTypography.titleLarge.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 16),
            IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? MColors.accent : MColors.text,
                size: 28,
              ),
              onPressed: onFavoritePressed,
            ),
          ],
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  const Icon(Icons.star, color: MColors.accent, size: 12),
                  const SizedBox(width: 4),
                  Text(
                    movie.voteAverage.toStringAsFixed(1),
                    style: MTypography.captionAccent,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(movie.releaseYear, style: MTypography.caption),
            const SizedBox(width: 12),
            Text(
              _formatRunTime(movie.runtime),
              style: MTypography.caption.copyWith(color: Colors.white70),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                movie.originCountry.firstOrNull ?? '-',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
