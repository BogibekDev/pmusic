import 'package:equatable/equatable.dart';

class ServerException extends Equatable implements Exception {
  const ServerException({required this.errorMessage, required this.errorCode});

  final String errorMessage;
  final num errorCode;

  @override
  List<Object?> get props => [errorMessage, errorCode];
}
