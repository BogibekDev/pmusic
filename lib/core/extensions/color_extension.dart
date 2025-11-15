import 'package:flutter/material.dart';
import 'package:pmusic/shared/colors/light_mode_colors.dart';
import 'package:pmusic/shared/colors/primitive_colors.dart';

extension ColorExtension on BuildContext {
  PrimitiveColors get colors => const LightModeColors();
}

extension OpacityExtension on Color {
  Color withCustomOpacity(double opacity) {
    assert(opacity >= 0.0 && opacity <= 1.0);

    return withAlpha((255.0 * opacity).round());
  }
}
