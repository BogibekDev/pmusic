import 'package:equatable/equatable.dart';
import 'package:pmusic/features/auth/domain/entities/song.dart';

abstract class AudioState extends Equatable {
  @override
  List<Object> get props => [];
}

class AudioInitial extends AudioState {}

class AudioLoading extends AudioState {}

class AudioLoaded extends AudioState {
  AudioLoaded(this.songs);

  final List<Song> songs;

  @override
  List<Object> get props => [songs];
}

class AudioSelected extends AudioState {
  AudioSelected(this.song);

  final Song song;

  @override
  List<Object> get props => [song];
}

class AudioPlaying extends AudioState {
  AudioPlaying(this.currentSong, this.songs);

  final Song currentSong;
  final List<Song> songs;

  @override
  List<Object> get props => [currentSong, songs];
}

class AudioPaused extends AudioState {
  AudioPaused(this.currentSong, this.songs);

  final Song currentSong;
  final List<Song> songs;

  @override
  List<Object> get props => [currentSong, songs];
}

class AudioError extends AudioState {
  AudioError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
