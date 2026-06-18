import 'package:get_it/get_it.dart';
import 'package:my_movies/data/datasaources/tmdb_api_datasaource.dart'; // Cek nama file & kelas di sini
import 'package:my_movies/data/repositories/tmdb_repository_impl.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_popular_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_top_rated_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_trending_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_upcoming_movies.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupInjector() async {
  await getIt.reset(dispose: true);

  // Tmdb
  getIt.registerLazySingleton<TmdbApiDatasaource>(() => TmdbApiDatasaource());

  getIt.registerLazySingleton<TmdbRepositoryImpl>(
    () => TmdbRepositoryImpl(getIt<TmdbApiDatasaource>()),
  );

  getIt.registerLazySingleton(
    () => FetchTrendingMovies(getIt<TmdbRepositoryImpl>()),
  );

  getIt.registerLazySingleton(
    () => FetchPopularMovies(getIt<TmdbRepositoryImpl>()),
  );

  getIt.registerLazySingleton(
    () => FetchTopRatedMovies(getIt<TmdbRepositoryImpl>()),
  );

  getIt.registerLazySingleton(
    () => FetchUpcomingMovies(getIt<TmdbRepositoryImpl>()),
  );

  getIt.registerFactory(
    () => TmdbBloc(
      fetchTrendingMovies: getIt<FetchTrendingMovies>(),
      fetchPopularMovies: getIt<FetchPopularMovies>(),
      fetchTopRatedMovies: getIt<FetchTopRatedMovies>(),
      fetchUpcomingMovies: getIt<FetchUpcomingMovies>(),
    ),
  );
}
