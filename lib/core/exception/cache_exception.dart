import 'package:equatable/equatable.dart';

class CacheException extends Equatable implements Exception {
  const CacheException({required this.errorMessage, required this.errorCode});

  final String errorMessage;
  final num errorCode;

  @override
  List<Object?> get props => [errorMessage, errorCode];
}
