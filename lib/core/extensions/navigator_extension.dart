import 'package:flutter/cupertino.dart';
import 'package:pmusic/core/arguments/navigation_arguments.dart';

extension NavigatorExtension on BuildContext {
  Future<RouteArguments?> push<T>(String name, {RouteArguments? argument}) async {
    final response = await Navigator.of(this).pushNamed<RouteArguments>(name, arguments: argument);

    return response;
  }

  void pop({RouteArguments? argument}) {
    Navigator.of(this).pop(argument);
  }

  void popAndRemoveUntil(String routeName) {
    Navigator.of(this).popUntil((route) => route.settings.name == routeName);
  }

  void pushAndRemoveUntil(String route, {String? predicateRoute}) {
    Navigator.of(
      this,
    ).pushNamedAndRemoveUntil(route, (details) => details.settings.name == predicateRoute);
  }

  void pushReplacement<RouteArguments>(String route, {RouteArguments? argument}) {
    Navigator.of(this).pushReplacementNamed(route, arguments: argument);
  }

  bool canPop() => Navigator.of(this).canPop();
}
