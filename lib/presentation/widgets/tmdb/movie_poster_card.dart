import 'package:flutter/material.dart';
import 'package:my_movies/presentation/utils/colors.dart';

class MoviePosterCard extends StatelessWidget {
  final String imageUrl;
  const MoviePosterCard({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
