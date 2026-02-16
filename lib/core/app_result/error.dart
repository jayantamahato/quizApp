class AppError {
  final String title;
  String? message = "No error message provided";
  ErrorType? errorType = ErrorType.unknown;
  AppError({required this.title, this.message, this.errorType});
}

enum ErrorType { unknown, network, server, model }
