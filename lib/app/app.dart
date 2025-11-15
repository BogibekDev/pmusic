import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:pmusic/core/localization_service/localization_service.dart';
import 'package:pmusic/core/routes/platform/platform_route.dart';
import 'package:pmusic/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:pmusic/features/song/data/repositories/audio_repository_impl.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_bloc.dart';
import 'package:pmusic/generated/app_localizations.dart';
import 'package:pmusic/shared/theme/app_theme.dart';
import 'package:provider/provider.dart';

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

    return ChangeNotifierProvider(
      create: (_) => LocalizationService.instance,
      child: Builder(
        builder: (context) {
          final appLocale = context.watch<LocalizationService>();

          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => AuthBloc()),
              BlocProvider(create: (context) => AudioBloc(AudioRepositoryImpl())),
            ],
            child: KeyboardDismisser(
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: AppTheme().lightTheme,
                themeAnimationCurve: Curves.slowMiddle,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                onGenerateRoute: PlatformRoute.instance.onGenerateRoute,
                supportedLocales: AppLocalizations.supportedLocales,
                locale: Locale(appLocale.locale),
                builder: (context, child) => child!,
              ),
            ),
          );
        },
      ),
    );
  }
}
