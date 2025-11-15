import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';

class MyAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  MyAudioHandler(this._player) {
    _instance = this;
    _player.playbackEventStream.map(_transformEvent).pipe(playbackState);
    _player.processingStateStream.listen((state) {
      if (state == ProcessingState.completed) {
        skipToNext();
      }
    });


    _player.sequenceStateStream.listen((sequenceState) {
      final current = sequenceState.currentSource?.tag as MediaItem?;
      if (current != null) {
        mediaItem.add(current);
      }
    });
  }

  static MyAudioHandler? _instance;

  static MyAudioHandler get instance => _instance!;

  Stream<Duration> get currentPositionSteam => _player.positionStream;

  Stream<Duration?> get durationSteam => _player.durationStream;

  final AudioPlayer _player;

  @override
  Future<void> play() => _player.play();

  @override
  Future<void> stop() => _player.stop();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  Future<void> seekTo(int position) async {
    final current = _player.position;

    final newPosition = current + Duration(seconds: position);

    final safePosition = newPosition < Duration.zero ? Duration.zero : newPosition;

    await _player.seek(safePosition);
  }

  @override
  Future<void> skipToNext() => _player.seekToNext();

  @override
  Future<void> fastForward() async {
    final newPosition = _player.position + const Duration(seconds: 10);
    await _player.seek(newPosition);
  }

  @override
  Future<void> rewind() async {
    final newPosition = _player.position - const Duration(seconds: 10);

    final safePos = newPosition < Duration.zero ? Duration.zero : newPosition;

    await _player.seek(safePos);
  }

  @override
  Future<void> skipToPrevious() => _player.seekToPrevious();

  PlaybackState _transformEvent(PlaybackEvent event) => PlaybackState(
    controls: [
      if (_player.playing) MediaControl.pause else MediaControl.play,
      MediaControl.rewind,
      MediaControl.fastForward,
    ],
    systemActions: {MediaAction.seek, MediaAction.skipToNext, MediaAction.skipToPrevious},
    androidCompactActionIndices: [0, 1, 2],
    processingState: _getProcessingState(_player.processingState),
    playing: _player.playing,
    updatePosition: _player.position,
    bufferedPosition: _player.bufferedPosition,
    speed: _player.speed,
    queueIndex: _player.currentIndex,
  );

  AudioProcessingState _getProcessingState(ProcessingState state) => switch (state) {
    ProcessingState.idle => AudioProcessingState.idle,
    ProcessingState.loading => AudioProcessingState.loading,
    ProcessingState.buffering => AudioProcessingState.buffering,
    ProcessingState.ready => AudioProcessingState.ready,
    ProcessingState.completed => AudioProcessingState.completed,
  };
}
