import 'package:notimoni/core/error/failure.dart';

sealed class Result<T> {
  const Result();
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}

abstract interface class UseCase<Out, In> {
  Future<Result<Out>> call(In params);
}

class NoParams {
  const NoParams();
}

