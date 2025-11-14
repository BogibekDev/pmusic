import 'package:flutter/material.dart';

extension AppTextStylesExtension on BuildContext {
  TextTheme get styles => Theme.of(this).textTheme;
}
