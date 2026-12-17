import 'package:flutter/foundation.dart';

import '../models/message.dart';

// PROVIDER: guarda la lista de mensajes del chat y notifica a la UI cuando cambia.
class ChatProvider extends ChangeNotifier {
  static const String currentUser = 'Yo';

  final List<Message> _messages = [
    Message(
      text: '¡Hola! Bienvenido al chat de clase.',
      sender: 'Bot',
      date: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
  ];

  List<Message> get messages => List.unmodifiable(_messages);

  // Añade un nuevo mensaje a la lista y avisa a los widgets que escuchan
  void send(String text, {String sender = currentUser}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    _messages.add(
      Message(
        text: trimmed,
        sender: sender,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}
