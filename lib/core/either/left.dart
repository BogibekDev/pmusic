part of 'either.dart';

class Left<L, R> extends Either<L, R> with EquatableMixin {
  const Left(this.value);

  final L value;

  @override
  List<Object?> get props => [value];
}
