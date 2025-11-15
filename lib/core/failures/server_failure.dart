import 'package:pmusic/core/exception/server_exception.dart';
import 'package:pmusic/core/failures/failure.dart';

final class ServerFailure extends Failure {
  const ServerFailure({required super.message, required super.code});

  factory ServerFailure.fromException(ServerException exception) =>
      ServerFailure(message: exception.errorMessage, code: exception.errorCode);

  @override
  List<Object?> get props => [message, code];
}
