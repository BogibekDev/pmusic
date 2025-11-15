import 'package:flutter/cupertino.dart';
import 'package:pmusic/shared/widgets/main_button/enums/main_button_state.dart';

final class MainButtonConfigs {
  const MainButtonConfigs({
    this.loaderColor,
    this.state = MainButtonState.primary,
    this.backgroundColor,
    this.textStyle,
    this.borderRadius,
    this.border,
    this.margin,
    this.padding,
    this.alignment = Alignment.center,
  });

  final MainButtonState state;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final BorderRadius? borderRadius;
  final Alignment? alignment;
  final BoxBorder? border;
  final Color? loaderColor;
}
