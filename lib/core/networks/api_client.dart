import 'package:dio/dio.dart';
import 'package:my_japan_tools/utils/logger/logger.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:my_japan_tools/utils/flavor/flavor_utils.dart';

class ApiClient {
  final Dio _dio = Dio();

  ApiClient() {
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(minutes: 5);
    _dio.options.headers['Accept'] = 'application/json';
    _dio.options.headers['Content-Type'] = 'application/json';
    _dio.options.headers['User-Agent'] = 'my-japan-tools-flutter/1.0 (language-learning app)';
    _dio.options.validateStatus = (status) => status! < 500;

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          AppLogger.network(
            method: options.method,
            url: options.uri.toString(),
            headers: options.headers,
            body: options.data,
          );
          return handler.next(options);
        },
        onResponse: (response, handler) async {
          AppLogger.network(
            method: response.requestOptions.method,
            url: response.requestOptions.uri.toString(),
            statusCode: response.statusCode,
            response: response.data,
          );
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          AppLogger.error(
            'API Error: ${e.message}',
            error: e,
            stackTrace: e.stackTrace,
            context: {
              'url': e.requestOptions.uri.toString(),
              'method': e.requestOptions.method,
              'statusCode': e.response?.statusCode,
              'response': e.response?.data,
            },
          );
          return handler.next(e);
        },
      ),
    );

    _dio.interceptors.add(
      RetryInterceptor(
        dio: _dio,
        retries: 3,
        retryDelays: const [
          Duration(seconds: 1),
          Duration(seconds: 2),
          Duration(seconds: 3),
        ],
      ),
    );
  }

  Dio getDio() => _dio;

  void setBearerToken(String? token) {
    if (token == null) return;
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<void> setupHostHeader() async {
    _dio.options.baseUrl = flavor.current.api.baseURL;
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onReceiveProgress,
  }) async {
    await setupHostHeader();
    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
    void Function(int, int)? onReceiveProgress,
  }) async {
    await setupHostHeader();
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
    void Function(int, int)? onReceiveProgress,
  }) async {
    await setupHostHeader();
    return _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    await setupHostHeader();
    return _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}
