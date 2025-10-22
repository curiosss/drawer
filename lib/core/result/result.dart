import '../errors/errors.dart';

class Result<T> {
  final T? data;
  final KError? error;

  const Result._({this.data, this.error});

  factory Result.success(T data) => Result._(data: data);
  factory Result.failure(KError error) => Result._(error: error);

  bool get isSuccess => data != null;
  bool get isFailure => error != null;
}
