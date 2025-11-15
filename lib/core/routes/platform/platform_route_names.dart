enum PlatformRoutes {
  splash('/'),
  main('/main'),
  home('/home'),
  downloads('/download'),
  queue('/queue'),
  player('/player'),
  onboarding('/onboarding'),
  unknownPage('/unknown-page');

  const PlatformRoutes(this.route);

  final String route;

  static PlatformRoutes fromString(String? value) {
    try {
      if (value == null) return unknownPage;

      final response = PlatformRoutes.values.firstWhere((item) => item.route == value);

      return response;
    } catch (_) {
      return unknownPage;
    }
  }
}
