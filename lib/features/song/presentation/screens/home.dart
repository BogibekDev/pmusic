import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmusic/core/extensions/navigator_extension.dart';
import 'package:pmusic/core/routes/platform/platform_route_names.dart';
import 'package:pmusic/features/auth/presentation/widgets/item_playlist.dart';
import 'package:pmusic/features/song/domain/arguments/player_arguments.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_bloc.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_event.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    context.read<AudioBloc>().add(LoadSongs());
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<AudioBloc, AudioState>(
          builder: (context, state) {
            if (state is AudioLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is AudioError) {
              return Center(child: Text(state.message));
            }

            if (state is AudioLoaded) {
              final songs = state.songs;

              if (songs.isEmpty) return const Center(child: Text('Empty'));

              return ListView.builder(
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final song = songs[index];

                  return PlaylistItem(
                    image: song.coverUrl,
                    name: song.title,
                    artist: song.artist,
                    duration: Duration(seconds: song.duration),
                    onItemClick: () {
                      context.push(
                        PlatformRoutes.player.route,
                        argument: PlayerArguments(currentSong: song),
                      );
                    },
                    onPlayClick: () {
                      // context.read<AudioBloc>().add(PlaySong(song));
                    },
                    onMoreClick: () {},
                  );
                },
              );
            }
            if (state is AudioPlaying) {
              final songs = state.songs;

              if (songs.isEmpty) return const Center(child: Text('Empty'));

              return ListView.builder(
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final song = songs[index];

                  return PlaylistItem(
                    image: song.coverUrl,
                    name: song.title,
                    artist: song.artist,
                    duration: Duration(seconds: song.duration),
                    onItemClick: () {
                      context.push(
                        PlatformRoutes.player.route,
                        argument: PlayerArguments(currentSong: song),
                      );
                    },
                    onPlayClick: () {
                      // context.read<AudioBloc>().add(PlaySong(song));
                    },
                    onMoreClick: () {},
                  );
                },
              );
            }
            if (state is AudioPaused) {
              final songs = state.songs;

              if (songs.isEmpty) return const Center(child: Text('Empty'));

              return ListView.builder(
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final song = songs[index];

                  return PlaylistItem(
                    image: song.coverUrl,
                    name: song.title,
                    artist: song.artist,
                    duration: Duration(seconds: song.duration),
                    onItemClick: () {
                      context.push(
                        PlatformRoutes.player.route,
                        argument: PlayerArguments(currentSong: song),
                      );
                    },
                    onPlayClick: () {
                      // context.read<AudioBloc>().add(PlaySong(song));
                    },
                    onMoreClick: () {},
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
