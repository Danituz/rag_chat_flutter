import 'package:dio/dio.dart';
import '../../core/api_client.dart';
import '../../core/models.dart';

class ChatRepository {
  final ApiClient _api = ApiClient();

  Future<String> ask(String message, List<Message> history) async {
    final body = ChatRequest(message: message, history: history).toJson();
    try {
      final resp = await _api.dio.post('/chat', data: body);
      if (resp.statusCode == 200 && resp.data is Map<String, dynamic>) {
        return ChatResponse.fromJson(resp.data).answer;
      }
      throw Exception('Respuesta inesperada del servidor');
    } on DioException catch (e) {
      final err = e.response?.data?.toString() ?? 'Error de red';
      throw Exception(err);
    }
  }
}
