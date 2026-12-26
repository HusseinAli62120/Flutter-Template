import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_notifier.dart';
import '../storage/storage_keys.dart';
import '../storage/storage_providers.dart';
import 'api_config.dart';

BaseOptions _baseOptions() => BaseOptions(
  baseUrl: ApiConfig.baseUrl,
  connectTimeout: ApiConfig.connectTimeout,
  receiveTimeout: ApiConfig.receiveTimeout,
  headers: const {'Accept': 'application/json'},
);

/// Unauthenticated Dio instance (login, register, refresh).
final publicDioProvider = Provider<Dio>((ref) {
  final dio = Dio(_baseOptions());
  ref.onDispose(dio.close);
  return dio;
});

/// Authenticated Dio instance with Bearer token injection and 401 refresh.
final privateDioProvider = Provider<Dio>((ref) {
  final dio = Dio(_baseOptions());
  dio.interceptors.add(_AuthInterceptor(ref, dio));
  ref.onDispose(dio.close);
  return dio;
});

class _AuthInterceptor extends QueuedInterceptor {
  _AuthInterceptor(this._ref, this._dio);

  final Ref _ref;
  final Dio _dio;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final String? accessToken = _ref.read(authProvider)?.accessToken;

    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final isUnauthorized = err.response?.statusCode == 401;
    final alreadyRetried = err.requestOptions.extra['retried'] == true;

    if (!isUnauthorized || alreadyRetried) {
      return handler.next(err);
    }

    final secureStorage = _ref.read(secureStorageProvider);
    final refreshToken = await secureStorage.read(StorageKeys.refreshToken);

    if (refreshToken == null || refreshToken.isEmpty) {
      await _ref.read(authProvider.notifier).logout();
      return handler.next(err);
    }

    // Try to refresh the token
    try {
      // Use publicDioProvider so this call does not re-enter _AuthInterceptor.
      final refreshResponse = await _ref
          .read(publicDioProvider)
          .post(ApiEndpoints.refresh, data: {'refreshToken': refreshToken});

      final data = refreshResponse.data;
      final newAccessToken = data?['accessToken'] as String?;
      final newRefreshToken = data?['refreshToken'] as String?;

      // Check if the access token exits, if not, logout
      if (newAccessToken == null || newAccessToken.isEmpty) {
        await _ref.read(authProvider.notifier).logout();
        return handler.next(err);
      }

      await _ref.read(authProvider.notifier).setAccessToken(newAccessToken);

      // Check if the refresh token exists, if so, set it to secure storage
      if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
        await secureStorage.write(StorageKeys.refreshToken, newRefreshToken);
      }

      // Retry the original request with the new token.
      final retryOptions = err.requestOptions
        ..headers['Authorization'] = 'Bearer $newAccessToken'
        ..extra['retried'] = true;

      final retryResponse = await _dio.fetch<dynamic>(retryOptions);
      return handler.resolve(retryResponse);
    } on DioException {
      await _ref.read(authProvider.notifier).logout();
      return handler.next(err);
    }
  }
}
