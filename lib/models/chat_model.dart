class ChatContact {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String? avatarUrl;
  final bool isGroup;

  const ChatContact({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.avatarUrl,
    this.isGroup = false,
  });
}

class ChatMessage {
  final String id;
  final String text;
  final String time;
  final bool isSentByMe;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.time,
    required this.isSentByMe,
  });
}
