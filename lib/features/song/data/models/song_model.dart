import 'package:pmusic/features/auth/domain/entities/song.dart';

class SongModel extends Song {
  SongModel({
    required super.id,
    required super.title,
    required super.artist,
    required super.duration,
    required super.audioUrl,
    required super.coverUrl,
  });

  factory SongModel.fromJson(Map<String, dynamic> json) => SongModel(
    id: json['id'],
    title: json['title'],
    artist: json['artist'],
    duration: json['duration'],
    audioUrl: json['audioUrl'],
    coverUrl: json['coverUrl'],
  );
}
