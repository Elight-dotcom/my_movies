import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:my_movies/presentation/bloc/navigation/navigation_event.dart';
import 'package:my_movies/presentation/bloc/navigation/navigation_state.dart';
import 'package:my_movies/presentation/pages/favorite_page.dart';
import 'package:my_movies/presentation/pages/home_page.dart';
import 'package:my_movies/presentation/pages/search_page.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/widgets/bottom_nav.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<NavigationBloc, NavigationState>(
      listener: (context, state) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: MColors.background,
            extendBody: true,
            body: IndexedStack(
              index: state.currentIndex,
              children: const [HomePage(), SearchPage(), FavoritePage()],
            ),
            bottomNavigationBar: BottomNav(
              currentIndex: state.currentIndex,
              onTap: (index) {
                context.read<NavigationBloc>().add(ChangeTabEvent(index));
              },
            ),
          );
        },
      ),
    );
  }
}
