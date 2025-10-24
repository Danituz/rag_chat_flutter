import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models.dart';
import 'chat_controller.dart';
import 'widgets/message_bubble.dart';
import 'widgets/input_bar.dart';
import 'widgets/typing_indicator.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _jumpBottom() {
    if (!_scroll.hasClients) return;
    _scroll.animateTo(
      _scroll.position.maxScrollExtent + 120,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<ChatController>();
    // autoscroll cuando cambia el árbol
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpBottom());

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Chatbot RAG'),
        leading: const Padding(
          padding: EdgeInsets.only(left: 8),
          child: Icon(Icons.bolt),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1, -1),
              end: Alignment(1, 1),
              colors: [Color(0xFF0E1116), Color(0xFF121826)],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0E1116), Color(0xFF0B0E14)],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: kToolbarHeight + 8),
            Expanded(
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.only(bottom: 8, top: 6),
                itemCount: c.messages.length + (c.loading ? 1 : 0),
                itemBuilder: (_, i) {
                  if (i < c.messages.length) {
                    return MessageBubble(message: c.messages[i]);
                  }
                  return const TypingIndicator();
                },
              ),
            ),
            if (c.error != null)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.shade700,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(c.error!, style: const TextStyle(color: Colors.white)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70, size: 18),
                      onPressed: () => setState(() => c.error = null),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(bottom: 6, top: 4),
              child: InputBar(
                onSend: (text) async =>
                    context.read<ChatController>().send(text),
                enabled: !c.loading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
