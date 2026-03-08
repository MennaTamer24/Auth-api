import 'package:dio/dio.dart';

class DioClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://fake.jsonmockapi.com/',
      headers: {"Content-Type": 'application/json'},
    ),
  );
  DioClient() {
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    );
  }
  Dio get dio => _dio;
}
