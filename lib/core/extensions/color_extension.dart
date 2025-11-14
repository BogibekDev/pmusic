import 'package:flutter/material.dart';
import 'package:pmusic/shared/colors/light_mode_colors.dart';
import 'package:pmusic/shared/colors/primitive_colors.dart';

extension ColorExtension on BuildContext {
  PrimitiveColors get colors => const LightModeColors();
}
