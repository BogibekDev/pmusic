part of 'platform_route.dart';

final class PlatformRoute {
  const PlatformRoute._();

  static PlatformRoute instance = const PlatformRoute._();

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final arguments = settings.arguments as RouteArguments?;

    final routeName = PlatformRoutes.fromString(settings.name);

    return switch (routeName) {
      PlatformRoutes.splash => fade(
        route: routeName.route,
        child: const SplashScreen(),
        arguments: arguments,
      ),

      PlatformRoutes.home => fade(
        route: routeName.route,
        child: const HomeScreen(),
        arguments: arguments,
      ),

      PlatformRoutes.main => fade(
        route: routeName.route,
        child: const MainScreen(),
        arguments: arguments,
      ),

      PlatformRoutes.downloads => fade(
        route: routeName.route,
        child: const DownloadsScreen(),
        arguments: arguments,
      ),

      PlatformRoutes.queue => fade(
        route: routeName.route,
        child: const QueueScreen(),
        arguments: arguments,
      ),

      PlatformRoutes.player => fade(
        route: routeName.route,
        child: const PlayerScreen(),
        arguments: arguments,
      ),

      PlatformRoutes.onboarding => fade(
        route: routeName.route,
        child: const OnboardingScreen(),
        arguments: arguments,
      ),

      PlatformRoutes.unknownPage => fade(
        route: routeName.route,
        child: const UnknownScreen(),
        arguments: arguments,
      ),
    };
  }
}
