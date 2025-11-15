

import 'package:pmusic/core/exception/cache_exception.dart';
import 'package:pmusic/core/failures/failure.dart';

final class CacheFailure extends Failure {
  const CacheFailure({required super.message, required super.code});


  factory CacheFailure.fromException(CacheException exception) =>
      CacheFailure(message: exception.errorMessage, code: exception.errorCode);

  @override
  List<Object?> get props => [message, code];
}
