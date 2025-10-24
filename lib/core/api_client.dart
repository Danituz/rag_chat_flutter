
import 'package:dio/dio.dart';

class ApiClient {
  /// Cambia el defaultValue por tu IP local si correrás en dispositivo físico.
  /// Para Web/Windows usa --dart-define (ver comandos al final).
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
  defaultValue: 'http://10.10.53.156:8000',
  );

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<bool> health() async {
    try {
      final r = await dio.get('/health');
      return r.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
