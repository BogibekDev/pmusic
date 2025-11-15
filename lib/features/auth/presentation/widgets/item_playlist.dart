import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pmusic/core/extensions/duration_extention.dart';
import 'package:pmusic/core/extensions/theme_extension.dart';
import 'package:pmusic/shared/assets/icons.dart';
import 'package:pmusic/shared/widgets/animation/scale.dart';

class PlaylistItem extends StatelessWidget {
  const PlaylistItem({
    required this.image,
    required this.name,
    required this.artist,
    required this.duration,
    required this.onItemClick,
    required this.onPlayClick,
    required this.onMoreClick,
    super.key,
  });

  final String image;
  final String name;
  final String artist;
  final Duration duration;
  final VoidCallback onItemClick;
  final VoidCallback onPlayClick;
  final VoidCallback onMoreClick;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: ScaleX(
      onTap: onItemClick,
      child: Row(
        spacing: 16,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            child: Image.asset(image, height: 80, width: 80, fit: BoxFit.cover),
          ),
          Expanded(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.styles.titleLarge,
                ),
                Row(
                  spacing: 12,
                  children: [
                    Text(
                      artist,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.styles.titleMedium,
                    ),
                    Text('|', style: context.styles.titleMedium),
                    Text(duration.mmSs, style: context.styles.titleMedium),
                  ],
                ),
              ],
            ),
          ),
          ScaleX(
            onTap: onPlayClick,
            child: SvgPicture.asset(AppIcons.icPlay, width: 20, height: 20, fit: BoxFit.cover),
          ),
          ScaleX(
            onTap: onMoreClick,
            child: SvgPicture.asset(AppIcons.icMore, width: 20, height: 20, fit: BoxFit.cover),
          ),
        ],
      ),
    ),
  );
}
