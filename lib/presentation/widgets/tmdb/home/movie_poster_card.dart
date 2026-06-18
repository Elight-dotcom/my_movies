import 'package:flutter/material.dart';
import 'package:my_movies/presentation/pages/detail_page.dart';
import 'package:my_movies/presentation/utils/colors.dart';

class MoviePosterCard extends StatelessWidget {
  final String imageUrl;
  final int tmdbId;
  final String title;
  const MoviePosterCard({
    super.key,
    required this.imageUrl,
    required this.tmdbId,
    required this.title,
  });

  void _navigateToDetailPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(title: title, tmdbId: tmdbId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _navigateToDetailPage(context),
      child: Container(
        width: 120,
        height: 180,
        margin: const EdgeInsets.only(right: 8.0),
        decoration: BoxDecoration(
          color: MColors.loadingColor,
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
