import 'package:flutter/material.dart';
import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/presentation/pages/detail_page.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/typography.dart';

class MovieCard extends StatelessWidget {
  final MovieDetail movie;
  final VoidCallback? onReturn;
  const MovieCard({super.key, required this.movie, this.onReturn});

  String _truncateOverview(String overview, {int maxLength = 100}) {
    if (overview.length <= maxLength) {
      return overview;
    }
    return '${overview.substring(0, maxLength)}...';
  }

  Future<void> _navigateToDetailPage(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(title: movie.title, tmdbId: movie.id),
      ),
    );

    if (context.mounted && onReturn != null) {
      onReturn!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _navigateToDetailPage(context),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: Image.network(
                movie.fullPosterUrl,
                width: 100,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 150,
                    color: MColors.loadingColor,
                    child: const Icon(Icons.movie, color: Colors.grey),
                  );
                },
              ),
            ),
            // Movie Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: MTypography.heading.copyWith(fontSize: 16),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _truncateOverview(movie.overview),
                      style: MTypography.caption.copyWith(
                        color: MColors.textSecondary,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: MColors.accent,
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: MTypography.captionAccent.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.calendar_today_rounded,
                          color: MColors.textSecondary,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(movie.releaseYear, style: MTypography.caption),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
