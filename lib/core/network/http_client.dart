import 'package:dio/dio.dart';

import '../app_result/error.dart';
import '../app_result/result.dart';
import '../app_result/success.dart';
import '../constants/app_constant.dart';

enum Method { get, post, put, delete }

class HttpClient {
  //singleton
  static final HttpClient _instance = HttpClient._internal();
  factory HttpClient() => _instance;
  HttpClient._internal() {
    {
      _dio.options.baseUrl = _baseUrl;
      _dio.options.headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_apiKey',
      };
    }
  }

  final String _baseUrl = AppConstant.apiBaseURL;
  final String _apiKey = AppConstant.apiKey;
  final Dio _dio = Dio();

  Future<AppResult<T>> _request<T>({
    required Method method,
    required String endpoint,
    Map<String, dynamic>? queryParameters,
    Function(Map<String, dynamic>)? fromJson,
    Map<String, dynamic>? body,
  }) async {
    try {
      switch (method) {
        case Method.get:
          {
            final response = await _dio.get(
              endpoint,
              queryParameters: queryParameters,
            );
            if (response.data == null) {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: 'No data found',
                  errorType: ErrorType.server,
                ),
              );
            }
            Map<String, dynamic> data = response.data;
            if (data['users'] != null) {
              return AppResult<T>(
                success: fromJson != null
                    ? AppSuccess<T>(data: fromJson(data))
                    : AppSuccess<T>(data: true as T),
              );
            } else {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: data['message'] ?? 'No message found from server',
                  errorType: ErrorType.server,
                ),
              );
            }
          }
        case Method.post:
          {
            final response = await _dio.post(endpoint, data: body);
            if (response.data == null) {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: 'No data found',
                  errorType: ErrorType.server,
                ),
              );
            }
            Map<String, dynamic> data = response.data;

            if (data['status'] == 'success') {
              return AppResult<T>(
                success: fromJson != null
                    ? AppSuccess<T>(data: fromJson(data['data']))
                    : AppSuccess<T>(data: true as T),
              );
            } else {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: data['message'] ?? 'No message found from server',
                  errorType: ErrorType.server,
                ),
              );
            }
          }
        case Method.put:
          {
            final response = await _dio.put(endpoint, data: body);
            if (response.data == null) {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: 'No data found',
                  errorType: ErrorType.server,
                ),
              );
            }
            Map<String, dynamic> data = response.data;

            if (data['status'] == 'success') {
              return AppResult<T>(
                success: fromJson != null
                    ? AppSuccess<T>(data: fromJson(data['data']))
                    : AppSuccess<T>(data: true as T),
              );
            } else {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: data['message'],
                  errorType: ErrorType.server,
                ),
              );
            }
          }
        case Method.delete:
          {
            final response = await _dio.delete(endpoint, data: body);
            if (response.data == null) {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: 'No data found',
                  errorType: ErrorType.server,
                ),
              );
            }
            Map<String, dynamic> data = response.data;

            if (data['status'] == 'success') {
              return AppResult<T>(
                success: fromJson != null
                    ? AppSuccess<T>(data: fromJson(data['data']))
                    : AppSuccess<T>(data: true as T),
              );
            } else {
              return AppResult<T>(
                error: AppError(
                  title: 'Error',
                  message: data['message'],
                  errorType: ErrorType.server,
                ),
              );
            }
          }
      }
    } catch (e) {
      if (e is DioException) {
        return AppResult<T>(
          error: AppError(
            title: 'Network Error',
            message: e.response?.data['message'],
            errorType: ErrorType.server,
          ),
        );
      }
      return AppResult<T>(
        error: AppError(
          title: 'App Error',
          message: e.toString(),
          errorType: ErrorType.model,
        ),
      );
    }
  }

  //getter
  Future<AppResult<T>> request<T>({
    required String endpoint,
    required Method method,
    Map<String, dynamic>? queryParameters,
    Function(Map<String, dynamic>)? fromJson,
    Map<String, dynamic>? body,
  }) => _request<T>(
    method: method,
    endpoint: endpoint,
    queryParameters: queryParameters,
    body: body,
    fromJson: fromJson,
  );
}
