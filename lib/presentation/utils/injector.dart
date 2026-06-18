import 'package:get_it/get_it.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_movie_account_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_movies/data/datasaources/tmdb_api_datasaource.dart';
import 'package:my_movies/data/datasaources/auth_local_datasource.dart';
import 'package:my_movies/data/repositories/tmdb_repository_impl.dart';
import 'package:my_movies/data/repositories/auth_repository_impl.dart';
import 'package:my_movies/domain/repositories/auth_repository.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_movie_detail.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_movie_recommendation.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_popular_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_search_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_top_rated_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_trending_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_upcoming_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/fetch_favorite_movies.dart';
import 'package:my_movies/domain/usecases/tmdb/toggle_favorite_movie.dart';
import 'package:my_movies/domain/usecases/auth/check_auth_usecase.dart';
import 'package:my_movies/domain/usecases/auth/login_usecase.dart';
import 'package:my_movies/domain/usecases/auth/logout_usecase.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_bloc.dart';
import 'package:my_movies/presentation/bloc/auth/auth_bloc.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupInjector() async {
  await getIt.reset(dispose: true);

  // Core
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Data Sources
  getIt.registerLazySingleton<TmdbApiDatasaource>(() => TmdbApiDatasaource());
  getIt.registerLazySingleton<AuthLocalDatasource>(
    () => AuthLocalDatasource(getIt<SharedPreferences>()),
  );

  // Repositories
  getIt.registerLazySingleton<TmdbRepositoryImpl>(
    () => TmdbRepositoryImpl(getIt<TmdbApiDatasaource>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      apiDatasource: getIt<TmdbApiDatasaource>(),
      localDatasource: getIt<AuthLocalDatasource>(),
    ),
  );

  // Use Case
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
  getIt.registerLazySingleton(
    () => FetchMovieDetail(getIt<TmdbRepositoryImpl>()),
  );
  getIt.registerLazySingleton(
    () => FetchMovieRecommendation(getIt<TmdbRepositoryImpl>()),
  );
  getIt.registerLazySingleton(
    () => FetchSearchMovies(getIt<TmdbRepositoryImpl>()),
  );
  getIt.registerLazySingleton(
    () => FetchFavoriteMovies(getIt<TmdbRepositoryImpl>()),
  );
  getIt.registerLazySingleton(
    () => ToggleFavoriteMovie(getIt<TmdbRepositoryImpl>()),
  );
  getIt.registerLazySingleton(
    () => FetchMovieAccountState(getIt<TmdbRepositoryImpl>()),
  );
  getIt.registerLazySingleton(() => CheckAuthUsecase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => LoginUsecase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => LogoutUsecase(getIt<AuthRepository>()));

  // Bloc
  getIt.registerFactory(
    () => AuthBloc(
      checkAuthUsecase: getIt<CheckAuthUsecase>(),
      loginUsecase: getIt<LoginUsecase>(),
      logoutUsecase: getIt<LogoutUsecase>(),
    ),
  );

  getIt.registerFactory(
    () => TmdbBloc(
      fetchTrendingMovies: getIt<FetchTrendingMovies>(),
      fetchPopularMovies: getIt<FetchPopularMovies>(),
      fetchTopRatedMovies: getIt<FetchTopRatedMovies>(),
      fetchUpcomingMovies: getIt<FetchUpcomingMovies>(),
      fetchMovieDetail: getIt<FetchMovieDetail>(),
      fetchMovieRecommendation: getIt<FetchMovieRecommendation>(),
      fetchSearchMovies: getIt<FetchSearchMovies>(),
      fetchFavoriteMovies: getIt<FetchFavoriteMovies>(),
      authLocalDatasource: getIt<AuthLocalDatasource>(),
    ),
  );

  getIt.registerLazySingleton<FavoriteBloc>(
    () => FavoriteBloc(
      fetchFavoriteMovies: getIt(),
      toggleFavoriteMovie: getIt(),
      authLocalDatasource: getIt(),
      fetchMovieAccountState: getIt(),
    ),
  );
}
