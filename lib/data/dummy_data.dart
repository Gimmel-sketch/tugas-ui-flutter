import '../models/chat_model.dart';

class DummyData {
  static final List<ChatContact> contacts = [
    const ChatContact(
      id: '1',
      name: 'John Smith',
      lastMessage: 'Hey, are we still meeting today?',
      time: '12:30',
      unreadCount: 2,
    ),
    const ChatContact(
      id: '2',
      name: 'Sarah Johnson',
      lastMessage: 'Thanks for the update!',
      time: '11:45',
      unreadCount: 0,
    ),
    const ChatContact(
      id: '3',
      name: 'Team Design',
      lastMessage: 'Alice: The new mockups are ready',
      time: '10:22',
      unreadCount: 5,
      isGroup: true,
    ),
    const ChatContact(
      id: '4',
      name: 'Mom',
      lastMessage: 'Call me when you get home',
      time: '09:15',
      unreadCount: 1,
    ),
    const ChatContact(
      id: '5',
      name: 'David Chen',
      lastMessage: 'Perfect, see you then',
      time: 'Yesterday',
      unreadCount: 0,
    ),
    const ChatContact(
      id: '6',
      name: 'Project Alpha',
      lastMessage: 'Bob: Meeting rescheduled to 3pm',
      time: 'Yesterday',
      unreadCount: 3,
      isGroup: true,
    ),
    const ChatContact(
      id: '7',
      name: 'Emily Watson',
      lastMessage: 'Sounds good!',
      time: 'Friday',
      unreadCount: 0,
    ),
    const ChatContact(
      id: '8',
      name: 'Coffee Club',
      lastMessage: "Mike: Who's joining tomorrow?",
      time: 'Friday',
      unreadCount: 7,
      isGroup: true,
    ),
  ];

  static final Map<String, List<ChatMessage>> messages = {
    '1': [
      const ChatMessage(
        id: 'm1',
        text: 'Hey! How are you doing?',
        time: '10:30',
        isSentByMe: false,
      ),
      const ChatMessage(
        id: 'm2',
        text: "Hi! I'm doing great, thanks for asking!",
        time: '10:32',
        isSentByMe: true,
      ),
      const ChatMessage(
        id: 'm3',
        text: "That's wonderful to hear",
        time: '10:33',
        isSentByMe: false,
      ),
      const ChatMessage(
        id: 'm4',
        text: 'Are we still on for the meeting tomorrow?',
        time: '10:33',
        isSentByMe: false,
      ),
      const ChatMessage(
        id: 'm5',
        text: 'Yes, absolutely! 2pm works perfectly for me',
        time: '10:35',
        isSentByMe: true,
      ),
      const ChatMessage(
        id: 'm6',
        text: 'Perfect! See you then',
        time: '10:36',
        isSentByMe: false,
      ),
      const ChatMessage(
        id: 'm7',
        text: 'Looking forward to it!',
        time: '10:37',
        isSentByMe: true,
      ),
    ],
  };

  static List<ChatMessage> getMessages(String contactId) {
    return messages[contactId] ?? [];
  }
}
