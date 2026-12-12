import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  final String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  Future<Map<String, dynamic>> get({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.get(
      '$_baseUrl/$endPoint',
      queryParameters: queryParameters,
    );
    return response.data;
  }
}
