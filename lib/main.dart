import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'repositories/auth_repository.dart';
import 'repositories/picsum_repository.dart';
import 'blocs/login/login_bloc.dart';
import 'blocs/home/home_bloc.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  final authRepo = AuthRepository();
  final picsumRepo = PicsumRepository();

  runApp(MultiRepositoryProvider(
    providers: [
      RepositoryProvider<AuthRepository>(create: (_) => authRepo),
      RepositoryProvider<PicsumRepository>(create: (_) => picsumRepo),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      textTheme: GoogleFonts.montserratTextTheme(),
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(
          create: (context) => LoginBloc(auth: context.read<AuthRepository>()),
        ),
        BlocProvider<HomeBloc>(
          create: (context) => HomeBloc(picsumRepo: context.read<PicsumRepository>()),
        ),
      ],
      child: MaterialApp(
        title: 'Assignment Flutter',
        theme: theme,
        home: const LoginScreen(),
        routes: {
          '/home': (_) => const HomeScreen(),
        },
      ),
    );
  }
}
