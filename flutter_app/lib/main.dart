import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_app/src/injection.dart' as di;
import 'package:flutter_app/src/presentation/screens/network/network_screen.dart';
import 'package:flutter_app/src/presentation/screens/network/bloc/network_bloc.dart';
import 'package:flutter_app/src/presentation/screens/login/bloc/login_bloc.dart';
import 'package:flutter_app/src/presentation/screens/splash/splash_screen.dart';
import 'package:flutter_app/src/utils/themes/app_themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.initializeDependencies();
  runApp(const FlutterApp());
}

class FlutterApp extends StatelessWidget {
  const FlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => di.sl<NetworkBloc>()..add(const ListenConnectionEvent()),
        ),
        BlocProvider(
          create: (context) => di.sl<LoginBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Attendance App',
        theme: AppThemes.mainThemeLight,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return NetworkScreen(child: child!);
        },
        home: const SplashScreen(),
      ),
    );
  }
}
