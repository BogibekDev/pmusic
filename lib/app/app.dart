import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:pmusic/core/routes/platform/platform_route.dart';
import 'package:pmusic/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pmusic/shared/theme/app_theme.dart';

class PMusicApp extends StatefulWidget {
  const PMusicApp({super.key});

  @override
  State<PMusicApp> createState() => _PMusicAppState();
}

class _PMusicAppState extends State<PMusicApp> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarBrightness: Brightness.light),
    );

    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AuthBloc())],
      child: KeyboardDismisser(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme().lightTheme,
          themeAnimationCurve: Curves.slowMiddle,
          onGenerateRoute: PlatformRoute.instance.onGenerateRoute,
          builder: (context, child) => child!,
        ),
      ),
    );
  }
}
