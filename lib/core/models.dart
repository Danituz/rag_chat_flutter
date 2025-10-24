class Message {
  final String role; // 'user' | 'assistant'
  final String content;
  final DateTime timestamp;

  Message({
    required this.role,
    required this.content,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

class ChatRequest {
  final String message;
  final List<Message> history;

  ChatRequest({required this.message, required this.history});

  Map<String, dynamic> toJson() => {
        'message': message,
        // el backend solo necesita role/content en history
        'history': history
            .map((m) => {'role': m.role, 'content': m.content})
            .toList(),
      };
}

class ChatResponse {
  final String answer;
  ChatResponse({required this.answer});
  factory ChatResponse.fromJson(Map<String, dynamic> json) =>
      ChatResponse(answer: json['answer'] ?? '');
}
