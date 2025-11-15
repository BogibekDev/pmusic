import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:pmusic/core/either/either.dart';
import 'package:pmusic/core/failures/failure.dart';
import 'package:pmusic/core/failures/local_failure.dart';
import 'package:pmusic/features/auth/domain/entities/song.dart';
import 'package:pmusic/features/song/data/models/song_model.dart';
import 'package:pmusic/features/song/domain/repositories/audio_repository.dart';

class AudioRepositoryImpl implements AudioRepository {
  @override
  Future<Either<Failure, List<Song>>> getSongs() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/resources/catalog.json');
      final List<dynamic> jsonList = json.decode(jsonString);

      final songs = jsonList
          .map((json) => SongModel.fromJson(json))
          .toList()
          .map(
            (model) => Song(
              id: model.id,
              title: model.title,
              artist: model.artist,
              duration: model.duration,
              audioUrl: model.audioUrl,
              coverUrl: model.coverUrl,
            ),
          )
          .toList();

      return Right(songs);
    } catch (e) {
      return Left(LocalFailure('JSON o\'qishda xato: $e'));
    }
  }
}
