import 'package:equatable/equatable.dart';

class Song extends Equatable {
  final String id;
  final String title;
  final String artist;
  final int duration;
  final String audioUrl;
  final String coverUrl;

  const Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.duration,
    required this.audioUrl,
    required this.coverUrl,
  });

  @override
  List<Object> get props => [id];
}