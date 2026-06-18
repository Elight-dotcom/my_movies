import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_bloc.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_event.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_state.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/injector.dart';
import 'package:my_movies/presentation/widgets/app_bar.dart';
import 'package:my_movies/presentation/widgets/tmdb/explore/movie_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late final TmdbBloc _exploreBloc;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _exploreBloc = getIt<TmdbBloc>()..add(FetchExploreEvent(null));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _exploreBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TmdbBloc>.value(
      value: _exploreBloc,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [const MAppBar(title: 'Explore')];
        },
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: MColors.text),
                  decoration: InputDecoration(
                    hintText: 'Search movies...',
                    hintStyle: const TextStyle(color: MColors.textSecondary),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: MColors.textSecondary,
                    ),
                    suffixIcon: ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _searchController,
                      builder: (context, value, child) {
                        return value.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(
                                  Icons.clear,
                                  color: MColors.textSecondary,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  _exploreBloc.add(FetchExploreEvent(null));
                                },
                              )
                            : const SizedBox.shrink();
                      },
                    ),
                    filled: true,
                    fillColor: Colors.black26,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: MColors.accent,
                        width: 1.5,
                      ),
                    ),
                  ),
                  onSubmitted: (query) {
                    _exploreBloc.add(FetchExploreEvent(query.trim()));
                  },
                  onChanged: (query) {
                    if (query.trim().isEmpty) {
                      _exploreBloc.add(FetchExploreEvent(null));
                    } else {
                      _exploreBloc.add(FetchExploreEvent(query.trim()));
                    }
                  },
                ),
              ),
              Expanded(
                child: BlocBuilder<TmdbBloc, TmdbState>(
                  builder: (context, state) {
                    if (state is TmdbLoading) {
                      return Center(
                        child: CircularProgressIndicator(color: MColors.accent),
                      );
                    }

                    if (state is TmdbExploreLoaded) {
                      if (state.movies.isEmpty) {
                        return const Center(
                          child: Text(
                            'No movies found',
                            style: TextStyle(color: MColors.textSecondary),
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 8.0,
                        ),
                        itemCount: state.movies.length,
                        itemBuilder: (context, index) {
                          final movie = state.movies[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: MovieCard(movie: movie),
                          );
                        },
                      );
                    }

                    if (state is TmdbError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.redAccent),
                          ),
                        ),
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
