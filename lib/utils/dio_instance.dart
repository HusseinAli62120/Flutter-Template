import 'package:dio/dio.dart';

class DioClient {
  // Private constructor so nobody else can do `DioClient()`
  DioClient._internal();

  // The single shared instance of the class
  static final DioClient _instance = DioClient._internal();

  factory DioClient() => _instance;

  // The actual Dio object, lazily initialized
  Dio? _dio;

  Dio get dio {
    _dio ??= Dio(
      BaseOptions(
        baseUrl: 'http://10.0.2.2:8000',
        contentType: 'application/json',
      ),
    );
    return _dio!;
  }
}
