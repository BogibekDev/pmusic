import 'package:equatable/equatable.dart';
import 'package:pmusic/features/auth/domain/entities/song.dart';

abstract class AudioEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadSongs extends AudioEvent {}

class PlaySong extends AudioEvent {
  PlaySong(this.song);

  final Song song;

  @override
  List<Object> get props => [song];
}

class PauseSong extends AudioEvent {}

class ResumeSong extends AudioEvent {}

class SeekTo extends AudioEvent {
  SeekTo(this.position);

  final Duration position;

  @override
  List<Object> get props => [position];
}

class NextMusic extends AudioEvent {
  NextMusic(this.song);

  final Song song;

  @override
  List<Object> get props => [song];
}

class PreviewsMusic extends AudioEvent {
  PreviewsMusic(this.song);

  final Song song;

  @override
  List<Object> get props => [song];
}

class SelectedSong extends AudioEvent {
  SelectedSong(this.song);

  final Song song;

  @override
  List<Object> get props => [song];
}
