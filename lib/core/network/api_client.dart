import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class ApiClient {
  final Dio dio;

  ApiClient(this.dio) {
    dio.options = BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    );
  }

  Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await dio.get(url);
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network Error');
    }
  }
}
