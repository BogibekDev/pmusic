part of 'either.dart';

class Right<L, R> extends Either<L, R> with EquatableMixin {
  const Right(this.value);

  final R value;

  @override
  List<Object?> get props => [value];
}
