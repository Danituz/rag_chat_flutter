import 'package:flutter/material.dart';
import '../../core/models.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository repo;
  ChatController(this.repo);

  final List<Message> messages = [];
  bool loading = false;
  String? error;

  Future<void> send(String text) async {
    if (text.trim().isEmpty || loading) return;
    error = null;

    messages.add(Message(role: 'user', content: text.trim()));
    loading = true;
    notifyListeners();

    try {
      final answer = await repo.ask(text.trim(), messages);
      messages.add(Message(role: 'assistant', content: answer));
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
