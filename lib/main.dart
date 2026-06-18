import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:my_movies/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:my_movies/presentation/bloc/tmdb/tmdb_bloc.dart';
import 'package:my_movies/presentation/bloc/auth/auth_bloc.dart';
import 'package:my_movies/presentation/bloc/auth/auth_event.dart';
import 'package:my_movies/presentation/bloc/auth/auth_state.dart';
import 'package:my_movies/presentation/pages/main_page.dart';
import 'package:my_movies/presentation/pages/login_page.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/injector.dart';

import 'presentation/utils/route_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupInjector();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationBloc>(create: (context) => NavigationBloc()),
        BlocProvider<TmdbBloc>(create: (context) => getIt<TmdbBloc>()),
        BlocProvider<AuthBloc>(
          create: (context) => getIt<AuthBloc>()..add(CheckAuthEvent()),
        ),
        BlocProvider<FavoriteBloc>(create: (context) => getIt<FavoriteBloc>()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'WareHaus Mobile',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
          scaffoldBackgroundColor: Colors.white,
        ),
        navigatorObservers: [routeObserver],
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is Authenticated) {
              return const MainPage();
            }
            if (state is Unauthenticated || state is AuthError) {
              return const LoginPage();
            }
            return const Scaffold(
              backgroundColor: MColors.background,
              body: Center(
                child: CircularProgressIndicator(color: MColors.accent),
              ),
            );
          },
        ),
      ),
    );
  }
}
