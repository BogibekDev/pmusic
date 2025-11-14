import 'package:flutter/cupertino.dart';
import 'package:pmusic/core/arguments/navigation_arguments.dart';

CupertinoPageRoute<T> fade<T extends RouteArguments?>({
  required String route,
  required Widget child,
  required RouteArguments? arguments,
  fullscreenDialog = false,
}) => CupertinoPageRoute<T>(
  settings: RouteSettings(name: route, arguments: arguments),
  builder: (context) => child,
  fullscreenDialog: fullscreenDialog,
);
