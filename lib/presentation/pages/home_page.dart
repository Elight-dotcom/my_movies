import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/domain/entities/movie_detail.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_bloc.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_event.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_state.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/widgets/app_bar.dart';
import 'package:my_movies/presentation/widgets/tmdb/home/movie_hero_slider.dart';
import 'package:my_movies/presentation/widgets/tmdb/home/movie_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<TmdbBloc>().add(FetchDashboardEvent());
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [const MAppBar(title: 'My Movies')];
      },
      body: BlocBuilder<TmdbBloc, TmdbState>(
        builder: (context, state) {
          if (state is TmdbLoading) {
            return Center(
              child: CircularProgressIndicator(color: MColors.accent),
            );
          }

          if (state is TmdbDashboardLoaded) {
            final heroMovies = (List<MovieDetail>.from(
              state.trendingMovies,
            )..shuffle()).take(5).toList();

            return ListView(
              padding: const EdgeInsets.only(top: 16.0, bottom: 100.0),
              children: [
                MovieHeroSlider(movies: heroMovies),
                const SizedBox(height: 24),
                MovieSection(
                  header: 'Trending Movies',
                  movies: state.trendingMovies,
                ),
                const SizedBox(height: 24),
                MovieSection(header: 'Popular', movies: state.popularMovies),
                const SizedBox(height: 24),
                MovieSection(header: 'Top Rated', movies: state.topRatedMovies),
                const SizedBox(height: 24),
                MovieSection(header: 'Upcoming', movies: state.upcomingMovies),
              ],
            );
          }

          if (state is TmdbError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.redAccent),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
