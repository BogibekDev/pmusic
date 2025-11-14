import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pmusic/core/extensions/localization_extension.dart';
import 'package:pmusic/core/extensions/navigator_extension.dart';
import 'package:pmusic/core/extensions/theme_extension.dart';
import 'package:pmusic/core/local_storage/cache.dart';
import 'package:pmusic/core/routes/platform/platform_route_names.dart';
import 'package:pmusic/shared/assets/icons.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1)).then((_) {
      final isShown = AppCacheStorage.isOnboardingShown;

      if (!isShown)
        context.pushReplacement(PlatformRoutes.onboarding.route);
      else
        context.pushReplacement(PlatformRoutes.home.route);
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16,
        children: [
          SvgPicture.asset(AppIcons.icLogo, width: 60, height: 60),
          Text(
            context.localizations.appName,
            style: context.styles.headlineLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    ),
  );
}
