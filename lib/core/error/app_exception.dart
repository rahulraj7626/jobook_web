/// Pure Dart domain exception representing failures when loading resources.
class AppException implements Exception {
  const AppException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => 'AppException($message)';
}
