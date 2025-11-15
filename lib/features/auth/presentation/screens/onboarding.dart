import 'package:flutter/material.dart';
import 'package:pmusic/core/extensions/color_extension.dart';
import 'package:pmusic/core/extensions/localization_extension.dart';
import 'package:pmusic/core/extensions/navigator_extension.dart';
import 'package:pmusic/core/extensions/theme_extension.dart';
import 'package:pmusic/core/local_storage/cache.dart';
import 'package:pmusic/core/routes/platform/platform_route_names.dart';
import 'package:pmusic/shared/assets/images.dart';
import 'package:pmusic/shared/widgets/main_button/main_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      alignment: AlignmentDirectional.topCenter,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 65),
            child: Image.asset(AppImages.onboarding, width: double.maxFinite, fit: BoxFit.cover),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
            decoration: const ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(60),
                  topRight: Radius.circular(60),
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 40,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: context.localizations.onboarding1,
                        style: context.styles.headlineMedium!.copyWith(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(
                        text: context.localizations.appName,
                        style: context.styles.headlineMedium!.copyWith(
                          color: context.colors.green600,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: ' now!',
                        style: context.styles.headlineMedium!.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                    style: context.styles.titleLarge!.copyWith(
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),

                Container(
                  width: 32,
                  height: 8,
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      begin: const Alignment(1.00, 1.00),
                      end: const Alignment(0.00, 0.00),
                      colors: [context.colors.green700, context.colors.green400],
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                  ),
                ),

                MainButton.linear(
                  onTap: () async {
                    await AppCacheStorage.setOnboardingShown();
                    context.pushReplacement(PlatformRoutes.main.route);
                  },
                  text: context.localizations.getStarted,
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
