sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is Failure<T>;

  T? get dataOrNull => this is Success<T> ? (this as Success<T>).data : null;

  Failure<T>? get errorOrNull => this is Failure<T> ? this as Failure<T> : null;

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Failure<T> error) onFailure,
  }) {
    final self = this;
    return self is Success<T> ? onSuccess(self.data) : onFailure(self as Failure<T>);
  }

  static Result<T> success<T>(T data) => Success<T>(data);

  static Result<T> failure<T>({
    String? message,
    int? code,
  }) => Failure<T>(
    message: message,
    code: code,
  );
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

final class Failure<T> extends Result<T> {
  const Failure({this.message, this.code});

  final String? message;
  final int? code;
}
