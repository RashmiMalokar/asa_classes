class ChatMessage {
  final String id;
  final String sender;
  final String message;
  final String time;
  final bool isMe;
  final bool isRead;

  const ChatMessage({
    required this.id,
    required this.sender,
    required this.message,
    required this.time,
    required this.isMe,
    required this.isRead,
  });
}
