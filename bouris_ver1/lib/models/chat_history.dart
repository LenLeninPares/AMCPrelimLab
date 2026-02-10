// Stores complete conversation na data for Pananatili ng data..

class ChatHistory {
  final String id;
  final String chatbotTitle;
  final String chatbotIcon;
  final DateTime timestamp;
  final String firstMessage;
  final List<Map<String, dynamic>> messages;

  ChatHistory({
    required this.id,
    required this.chatbotTitle,
    required this.chatbotIcon,
    required this.timestamp,
    required this.firstMessage,
    required this.messages,
  });

  // Eto yung makiki nating oras sa history at sa lahat ng chat not immutable
  String get formattedTime {
    return '${
        timestamp.day.toString().padLeft(2, '0')}/'
        '${timestamp.month.toString().padLeft(2, '0')}'
        '/${timestamp.year} '
        '${timestamp.hour.toString().padLeft(2, '0')}:'
        '${timestamp.minute.toString().padLeft(2, '0')}'
        '${timestamp.hour >= 12 ? 'pm' : 'am'}';
  }
}

