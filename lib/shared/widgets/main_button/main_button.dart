import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pmusic/core/extensions/color_extension.dart';
import 'package:pmusic/core/extensions/theme_extension.dart';
import 'package:pmusic/shared/widgets/animation/riple.dart';
import 'package:pmusic/shared/widgets/animation/rotate_ring_loader.dart';
import 'package:pmusic/shared/widgets/animation/scale.dart';
import 'package:pmusic/shared/widgets/animation/slide_up.dart';
import 'package:pmusic/shared/widgets/main_button/enums/main_button_action_state.dart';
import 'package:pmusic/shared/widgets/main_button/enums/main_button_state.dart';
import 'package:pmusic/shared/widgets/main_button/main_button_config.dart';
import 'package:pmusic/shared/widgets/main_button/main_button_controllert.dart';

class MainButton extends StatelessWidget {
  const MainButton({
    super.key,
    this.onTap,
    this.controller,
    this.text,
    this.configs = const MainButtonConfigs(),
    this.child,
    this.delayedDuration,
  });

  factory MainButton.danger({
    String? text,
    Widget? child,
    VoidCallback? onTap,
    MainButtonController? controller,
  }) => MainButton(
    text: text,
    configs: const MainButtonConfigs(state: MainButtonState.danger),
    controller: controller,
    onTap: onTap,
    child: child,
  );

  factory MainButton.linear({
    String? text,
    Widget? child,
    VoidCallback? onTap,
    MainButtonController? controller,
  }) => MainButton(
    configs: const MainButtonConfigs(state: MainButtonState.linear),
    text: text,
    controller: controller,
    onTap: onTap,
    child: child,
  );

  factory MainButton.secondary({
    String? text,
    Widget? child,
    VoidCallback? onTap,
    MainButtonController? controller,
  }) => MainButton(
    text: text,
    configs: const MainButtonConfigs(state: MainButtonState.secondary),
    controller: controller,
    onTap: onTap,
    child: child,
  );

  final String? text;
  final Widget? child;
  final MainButtonConfigs? configs;
  final VoidCallback? onTap;
  final MainButtonController? controller;
  final Duration? delayedDuration;

  @override
  Widget build(BuildContext context) => StreamBuilder<MainButtonActionState>(
    stream: controller?.state,
    builder: (context, snapshot) {
      final actionState = snapshot.data ?? MainButtonActionState.pure;

      return SlideUpFadeTransition(
        delayedDuration: delayedDuration,
        child: ScaleX(
          isDisabled: actionState.isDisabled || actionState.isLoading,
          child: ClipRRect(
            borderRadius: configs?.borderRadius ?? BorderRadius.circular(16),
            clipBehavior: Clip.hardEdge,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 48, maxWidth: double.maxFinite),
              child: RippleEffect(
                isDisabled: actionState.isDisabled || actionState.isLoading,
                onTap: () {
                  HapticFeedback.heavyImpact();

                  if (onTap == null) return;

                  onTap!();
                },
                rippleColor: context.colors.red50,
                child: Container(
                  height: 48,
                  width: double.maxFinite,
                  clipBehavior: Clip.hardEdge,
                  padding: configs?.padding,
                  margin: configs?.margin,
                  alignment: configs?.alignment,
                  decoration: BoxDecoration(
                    gradient: switch (configs?.state) {
                      MainButtonState.linear => LinearGradient(
                        colors: [context.colors.green400, context.colors.green600],
                        stops: const [0, 0.8],
                      ),
                      _ => null,
                    },
                    borderRadius: configs?.borderRadius ?? BorderRadius.circular(16),
                    border: configs?.border,
                    color:
                        configs?.backgroundColor ??
                        delegateButtonBackgroundColor(context, configs?.state, actionState),
                  ),
                  child: Builder(
                    builder: (context) {
                      if (actionState.isLoading)
                        return RotatingRingLoader(
                          color: configs?.loaderColor ?? context.colors.primary,
                        );

                      if (text != null) {
                        return Text(
                          text!,
                          style:
                              configs?.textStyle ??
                              context.styles.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.colors.primary,
                              ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        );
                      }

                      if (child != null) return child!;

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );

  Color? delegateButtonBackgroundColor(
    BuildContext context,
    MainButtonState? state,
    MainButtonActionState actionState,
  ) {
    if (actionState.isDisabled) return context.colors.blue200;

    return switch (state) {
      MainButtonState.primary => context.colors.green400,
      MainButtonState.secondary => context.colors.blue700,
      MainButtonState.danger => context.colors.red400,
      _ => null,
    };
  }
}
