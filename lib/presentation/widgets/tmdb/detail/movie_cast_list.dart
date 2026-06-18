import 'package:flutter/material.dart';
import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/typography.dart';

class MovieCastList extends StatelessWidget {
  final List<Cast>? cast;

  const MovieCastList({super.key, required this.cast});

  @override
  Widget build(BuildContext context) {
    if (cast == null || cast!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Top Cast',
          style: MTypography.heading.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cast!.length,
            itemBuilder: (context, index) {
              final actor = cast![index];
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: SizedBox(
                  width: 80,
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundColor: MColors.loadingColor,
                        backgroundImage: NetworkImage(actor.fullProfileUrl),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        actor.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: MTypography.caption.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        actor.character,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: MTypography.caption.copyWith(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
