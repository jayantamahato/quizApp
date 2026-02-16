import 'error.dart';
import 'success.dart';

class AppResult<T> {
  final AppSuccess<T>? success;
  final AppError? error;
  AppResult({this.success, this.error});
}
