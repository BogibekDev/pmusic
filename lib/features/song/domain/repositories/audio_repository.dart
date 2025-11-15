import 'package:pmusic/core/either/either.dart';
import 'package:pmusic/core/failures/failure.dart';
import 'package:pmusic/features/auth/domain/entities/song.dart';

abstract class AudioRepository {
  Future<Either<Failure, List<Song>>> getSongs();
}
