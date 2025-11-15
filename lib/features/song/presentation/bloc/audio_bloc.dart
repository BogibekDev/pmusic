import 'package:audio_service/audio_service.dart';
import 'package:bloc/bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:pmusic/core/audio_handler/audio_handler.dart';
import 'package:pmusic/features/auth/domain/entities/song.dart';
import 'package:pmusic/features/song/domain/repositories/audio_repository.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_event.dart';
import 'package:pmusic/features/song/presentation/bloc/audio_state.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState> {
  AudioBloc(this.repository) : super(AudioInitial()) {
    on<LoadSongs>(_onLoadSongs);
    on<PlaySong>(_onPlaySong);
    on<PauseSong>(_onPauseSong);
    on<ResumeSong>(_onResumeSong);
    on<NextMusic>(_onNextMusic);
    on<PreviewsMusic>(_onPreviewsMusic);

    on<SeekTo>(_onSeekTo);

    _initAudioService();
  }

  Future<void> _initAudioService() async {
    _audioHandler = await AudioService.init(
      builder: () => MyAudioHandler(_player),
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'dev.bogibek.pmusic',
        androidNotificationChannelName: 'Music Player',
        androidNotificationOngoing: true,

      ),
    );
  }

  Future<void> _onLoadSongs(LoadSongs event, Emitter<AudioState> emit) async {
    emit(AudioLoading());
    final result = await repository.getSongs();

    result.either((failure) => emit(AudioError(failure.message)), (songs) {
      _generateList(songs);
      emit(AudioLoaded(songs));
    });
  }

  Future<void> _onNextMusic(NextMusic event, Emitter<AudioState> emit) async {
    final currentState = state;

    if (currentState is AudioLoaded ||
        currentState is AudioPlaying ||
        currentState is AudioPaused) {
      final List<Song> songs = currentState is AudioLoaded
          ? currentState.songs
          : (currentState as dynamic).songs;

      final index = songs.indexOf(event.song);
      final hasNext = index + 1 < songs.length;

      if (!hasNext) return;

      add(PlaySong(songs[index + 1]));
    }
  }

  Future<void> _onPreviewsMusic(PreviewsMusic event, Emitter<AudioState> emit) async {
    final currentState = state;

    if (currentState is AudioLoaded ||
        currentState is AudioPlaying ||
        currentState is AudioPaused) {
      final List<Song> songs = currentState is AudioLoaded
          ? currentState.songs
          : (currentState as dynamic).songs;

      final index = songs.indexOf(event.song);
      final hasPreviews = index - 1 >= 0;

      if (!hasPreviews) return;

      add(PlaySong(songs[index - 1]));
    }
  }

  void _generateList(List<Song> songs) async {
    _playlist = ConcatenatingAudioSource(
      children: songs
          .map(
            (song) => AudioSource.asset(
              '${song.audioUrl}',
              tag: MediaItem(
                id: song.id,
                title: song.title,
                artist: song.artist,
                //artUri: Uri.parse('${song.coverUrl}'),
                duration: Duration(seconds: song.duration),
              ),
            ),
          )
          .toList(),
    );

    await _player.setAudioSource(_playlist!);
  }

  Future<void> _onPlaySong(PlaySong event, Emitter<AudioState> emit) async {
    final currentState = state;

    if (currentState is AudioLoaded ||
        currentState is AudioPlaying ||
        currentState is AudioPaused) {
      final List<Song> songs = currentState is AudioLoaded
          ? currentState.songs
          : (currentState as dynamic).songs;

      final index = songs.indexOf(event.song);

      if (_player.currentIndex == index) return;

      await _player.seek(Duration.zero, index: index);

      _player.play();

      emit(AudioPlaying(event.song, songs));
    }
  }

  Future<void> _onPauseSong(PauseSong event, Emitter<AudioState> emit) async {
    await _player.pause();

    if (state is AudioPlaying) {
      final s = state as AudioPlaying;
      emit(AudioPaused(s.currentSong, s.songs));
    }
  }

  Future<void> _onResumeSong(ResumeSong event, Emitter<AudioState> emit) async {
    _player.play();

    if (state is AudioPaused) {
      final s = state as AudioPaused;
      emit(AudioPlaying(s.currentSong, s.songs));
    }
  }

  Future<void> _onSeekTo(SeekTo event, Emitter<AudioState> emit) async {
    await _player.seek(event.position);
  }

  @override
  Future<void> close() {
    _player.dispose();
    return super.close();
  }

  final AudioRepository repository;
  late final AudioHandler _audioHandler;

  final AudioPlayer _player = AudioPlayer();

  ConcatenatingAudioSource? _playlist;
}
