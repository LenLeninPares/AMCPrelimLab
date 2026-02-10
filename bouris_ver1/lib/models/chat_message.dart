class ChatMessage {

  // User to chatbot since itong models part nato ay immutable and required
  // Pag-represent ng data o nag iimbak ng datas = final and required time and text
  // and user/chatbot if true baq may laman or false
  final String text;
  final bool isUserMessage;
  final DateTime timestamp;

  ChatMessage ({
    required this.text,
    required this.isUserMessage,
    required this.timestamp,
});
}