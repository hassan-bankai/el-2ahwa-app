class MessageEntity {
  final String id;
  final String senderId;
  final String senderName;
  final String text;
  final String type;
  final DateTime timestamp;
  final List<String> readBy;

  const MessageEntity({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.text,
    required this.type,
    required this.timestamp,
    required this.readBy,
  });
}

enum MessageType {
  text("text"),
  image("image"),
  audio("audio"),
  video("video");

  const MessageType(this.value);
  final String value;
}
