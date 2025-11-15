import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pmusic/core/audio_handler/audio_handler.dart';
import 'package:pmusic/core/extensions/color_extension.dart';
import 'package:pmusic/core/extensions/duration_extention.dart';
import 'package:pmusic/core/extensions/theme_extension.dart';
import 'package:pmusic/features/auth/domain/entities/song.dart';
import 'package:pmusic/features/song/domain/arguments/player_arguments.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_bloc.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_event.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_state.dart';
import 'package:pmusic/shared/assets/icons.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  double currentDuration = 0;
  bool isLiked = false;
  bool isDownloaded = false;
  late Song currentSong;

  @override
  Widget build(BuildContext context) {
    currentSong = (ModalRoute.of(context)!.settings.arguments as PlayerArguments).currentSong;
    context.read<AudioBloc>().add(PlaySong(currentSong));
    return BlocBuilder<AudioBloc, AudioState>(
      builder: (context, state) {
        if (state is AudioPlaying) {
          currentSong = state.currentSong;
        }
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: context.colors.green400,
            title: Text(
              currentSong.title,
              style: context.styles.titleSmall?.copyWith(color: context.colors.primary),
            ),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(40)),
                  child: Image.asset(
                    currentSong.coverUrl,
                    width: 380,
                    height: 380,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  currentSong.artist,
                  textAlign: TextAlign.center,
                  style: context.styles.titleMedium,
                ),
                const SizedBox(height: 20),
                Text(
                  currentSong.title,
                  textAlign: TextAlign.center,
                  style: context.styles.titleMedium,
                ),
                const SizedBox(height: 20),
                const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
                const SizedBox(height: 20),
                StreamBuilder(
                  stream: MyAudioHandler.instance.currentPositionSteam,
                  builder: (context, value) => SliderTheme(
                    data: const SliderThemeData(padding: EdgeInsets.zero),
                    child: Slider.adaptive(
                      max: currentSong.duration.toDouble(),
                      activeColor: const Color(0xFF06C149),
                      inactiveColor: const Color(0xFFE0E0E0),
                      value: value.data?.inSeconds.toDouble() ?? 0,
                      onChanged: (newValue) {
                        MyAudioHandler.instance.seek(Duration(seconds: newValue.toInt()));
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    StreamBuilder(
                      stream: MyAudioHandler.instance.currentPositionSteam,
                      builder: (context, value) =>
                          Text(value.data?.mmSs ?? '00:00', style: context.styles.titleMedium),
                    ),
                    const Spacer(),
                    Text(
                      Duration(seconds: currentSong.duration).mmSs,
                      style: context.styles.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        context.read<AudioBloc>().add(PreviewsMusic(currentSong));
                      },
                      icon: SvgPicture.asset(
                        AppIcons.previous,
                        height: 28,
                        width: 28,
                        fit: BoxFit.cover,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        MyAudioHandler.instance.seekTo(-10);
                      },
                      icon: SvgPicture.asset(
                        AppIcons.minus10sec,
                        height: 28,
                        width: 28,
                        fit: BoxFit.cover,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        if (state is AudioPlaying) {
                          context.read<AudioBloc>().add(PauseSong());
                        } else if (state is AudioPaused) {
                          context.read<AudioBloc>().add(ResumeSong());
                        } else {
                          context.read<AudioBloc>().add(PlaySong(currentSong));
                        }
                      },
                      icon: SvgPicture.asset(
                        state is AudioPlaying ? AppIcons.pauseIcon : AppIcons.icPlay,
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        MyAudioHandler.instance.seekTo(10);
                      },
                      icon: SvgPicture.asset(
                        AppIcons.plus10sec,
                        height: 28,
                        width: 28,
                        fit: BoxFit.cover,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        context.read<AudioBloc>().add(NextMusic(currentSong));
                      },
                      icon: SvgPicture.asset(
                        AppIcons.next,
                        height: 28,
                        width: 28,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
