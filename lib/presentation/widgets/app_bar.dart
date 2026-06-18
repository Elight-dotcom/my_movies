import 'package:flutter/material.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/typography.dart';

class MAppBar extends StatelessWidget {
  final String title;
  const MAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: Text(title.toUpperCase(), style: MTypography.titleLarge),

      backgroundColor: MColors.background,
      centerTitle: true,
      elevation: 0,
      floating: true,
      pinned: false,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: GestureDetector(
            onTap: () {
              debugPrint("Avatar pressed");
            },
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: MColors.loadingColor,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=33'),
            ),
          ),
        ),
      ],
    );
  }
}
