import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pmusic/core/extensions/color_extension.dart';
import 'package:pmusic/shared/widgets/shimmer.dart';

class CachedImage extends StatelessWidget {
  const CachedImage({
    required this.image,
    this.placeholderSvg = '',
    this.fit = BoxFit.cover,
    this.width = 32,
    this.height = 32,
    super.key,
  });

  final String image;
  final String placeholderSvg;
  final double width;
  final double height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => switch (image.isNotEmpty) {
    (true) => CachedNetworkImage(
      width: width,
      height: height,
      imageUrl: image,
      fit: fit,
      errorWidget: (context, url, error) => Center(
        child: switch (placeholderSvg.isNotEmpty) {
          (true) => SvgPicture.asset(
            placeholderSvg,
            width: width,
            height: height,
            colorFilter: ColorFilter.mode(context.colors.blue500, BlendMode.srcIn),
          ),
          (false) => ShimmerLoading(width: width, height: height),
        },
      ),
      placeholder: (context, url) => Center(
        child: switch (placeholderSvg.isNotEmpty) {
          (true) => SvgPicture.asset(
            placeholderSvg,
            width: width,
            height: height,
            colorFilter: ColorFilter.mode(context.colors.blue500, BlendMode.srcIn),
          ),
          (false) => ShimmerLoading(width: width, height: height),
        },
      ),
    ),
    (false) => Center(
      child: switch (placeholderSvg.isNotEmpty) {
        (true) => SvgPicture.asset(
          placeholderSvg,
          width: width,
          height: height,
          colorFilter: ColorFilter.mode(context.colors.blue500, BlendMode.srcIn),
        ),
        (false) => ShimmerLoading(width: width, height: height),
      },
    ),
  };
}
