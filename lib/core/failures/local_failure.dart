import 'package:pmusic/core/failures/failure.dart';

class LocalFailure extends Failure {
  const LocalFailure([String message = 'Ma\'lumot yuklashda xato'])
    : super(message: message, code: 0);

  @override
  List<Object?> get props => [message, code];
}

class AudioFailure extends Failure {
  const AudioFailure([String message = 'Audio ijroda xato']) : super(message: message, code: 0);

  @override
  List<Object?> get props => [message, code];
}
