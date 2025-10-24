import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Future<void> Function(String) onSend;
  final bool enabled;
  const InputBar({super.key, required this.onSend, required this.enabled});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  late final AnimationController _ac =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 220));

  @override
  void dispose() {
    _controller.dispose();
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canSend = widget.enabled && _controller.text.trim().isNotEmpty;
    canSend ? _ac.forward() : _ac.reverse();

    return SafeArea(
      child: Row(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(left: 12, right: 8, bottom: 8, top: 4),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white12),
              ),
              child: TextField(
                controller: _controller,
                enabled: widget.enabled,
                minLines: 1,
                maxLines: 5,
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _submit(),
                decoration: const InputDecoration(
                  hintText: 'Escribe tu pregunta…',
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12, bottom: 8),
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.95, end: 1.05).animate(
                CurvedAnimation(parent: _ac, curve: Curves.easeOutBack),
              ),
              child: FloatingActionButton(
                mini: true,
                backgroundColor:
                    canSend ? const Color(0xFF2A6DF4) : Colors.white10,
                onPressed: canSend ? _submit : null,
                child: const Icon(Icons.send, size: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
    setState(() {});
  }
}
