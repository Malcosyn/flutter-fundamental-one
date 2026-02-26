sealed class ResultState<T> {
  const ResultState();
}

class LoadingState<T> extends ResultState<T> {
  const LoadingState();
}

class ErrorState<T> extends ResultState<T> {
  final String message;

  const ErrorState(this.message);
}

class EmptyState<T> extends ResultState<T> {
  final String message;

  const EmptyState(this.message);
}

class SuccessState<T> extends ResultState<T> {
  final T data;

  const SuccessState(this.data);
}
