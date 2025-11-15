import 'package:flutter/material.dart';
import 'package:pmusic/core/extensions/color_extension.dart';
import 'package:pmusic/core/extensions/null_checker.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({
    required this.width,
    required this.height,
    super.key,
    this.borderRadius,
    this.shape,
  });

  final double width;
  final double height;

  final double? borderRadius;
  final BoxShape? shape;

  @override
  Widget build(BuildContext context) => Shimmer.fromColors(
    baseColor: context.colors.inputColor,
    highlightColor: context.colors.primary,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.colors.inputColor,
        shape: shape ?? BoxShape.rectangle,
        borderRadius: switch (borderRadius.isNotNull) {
          true => BorderRadius.circular(borderRadius!),
          _ => null,
        },
      ),
    ),
  );
}
