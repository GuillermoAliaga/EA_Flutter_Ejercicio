// Modelo de mensaje para el chat sencillo (sin websockets).
class Message {
  final String text;
  final String sender;
  final DateTime date;

  Message({
    required this.text,
    required this.sender,
    required this.date,
  });

  // Convierte un mapa JSON en un objeto Message
  factory Message.fromJson(Map<String, dynamic> json) {
    final rawDate = json['date'];
    return Message(
      text: json['text'] as String? ?? '',
      sender: json['sender'] as String? ?? '',
      date: rawDate is String
          ? DateTime.tryParse(rawDate) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  // Convierte el objeto Message en un mapa JSON
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'sender': sender,
      'date': date.toIso8601String(),
    };
  }
}
