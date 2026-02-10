import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/chat_message.dart';
import '../models/chatbot.dart';
import '../models/chat_history.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';
import '../services/gemini_service.dart';

class ChatScreenWithBot extends StatefulWidget {
  final Chatbot chatbot;
  final ChatHistory? previousHistory;
  final Function(ChatHistory) onSaveHistory;

  const ChatScreenWithBot({
    Key? key,
    required this.chatbot,
    this.previousHistory,
    required this.onSaveHistory,
  }) : super(key: key);

  @override
  ChatScreenWithBotState createState() => ChatScreenWithBotState();
}

class ChatScreenWithBotState extends State<ChatScreenWithBot> {
  final List<ChatMessage> messages = [];
  final ScrollController scrollController = ScrollController();
  bool isLoading = false;
  late String sessionId;

  @override
  void initState() {
    super.initState();
    sessionId = const Uuid().v4();

    // Load previous history if available
    if (widget.previousHistory != null) {
      for (var msg in widget.previousHistory!.messages) {
        messages.add(ChatMessage(
          text: msg['text'],
          isUserMessage: msg['isUserMessage'],
          timestamp: DateTime.parse(msg['timestamp']),
        ));
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollToBottom();
      });
    }
  }

  void addMessage(String text, bool isUser) {
    setState(() {
      messages.add(ChatMessage(
        text: text,
        isUserMessage: isUser,
        timestamp: DateTime.now(),
      ));
    });
    scrollToBottom();
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> handleSend(String text) async {
    addMessage(text, true);

    setState(() {
      isLoading = true;
    });

    try {
      final aiResponse = await GeminiService.sendMessage(
        text,
        systemPrompt: widget.chatbot.prompt,
      );

      setState(() {
        isLoading = false;
      });

      addMessage(aiResponse, false);
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      addMessage('❌ Error: $e', false);
    }
  }

  void _saveAndExit() {
    // Save chat history
    final firstUserMsg = messages.firstWhere(
      (msg) => msg.isUserMessage,
      orElse: () => ChatMessage(text: 'Chat session', isUserMessage: true, timestamp: DateTime.now()),
    );

    final history = ChatHistory(
      id: sessionId,
      chatbotTitle: widget.chatbot.title,
      chatbotIcon: widget.chatbot.icon,
      timestamp: DateTime.now(),
      firstMessage: firstUserMsg.text,
      messages: messages.map((msg) => {
        'text': msg.text,
        'isUserMessage': msg.isUserMessage,
        'timestamp': msg.timestamp.toIso8601String(),
      }).toList(),
    );

    widget.onSaveHistory(history);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _saveAndExit();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.chatbot.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'monospace',
              letterSpacing: 1.0,
            ),
          ),
          backgroundColor: widget.chatbot.color,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: _saveAndExit,
          ),
        ),
        body: Stack(
          children: [
            // Background
            Container(color: Colors.pink[50]),

            // Chat content
            Column(
              children: [
                Expanded(
                  child: messages.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.chatbot.icon,
                                style: TextStyle(fontSize: 80),
                              ),
                              SizedBox(height: 20),
                              Text(
                                'Start chatting with ${widget.chatbot.title}',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          controller: scrollController,
                          padding: EdgeInsets.all(12),
                          itemCount: messages.length,
                          itemBuilder: (context, index) {
                            return MessageBubble(
                              message: messages[index],
                            );
                          },
                        ),
                ),
                if (isLoading)
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 12),
                        Text('${widget.chatbot.icon} Thinking...'),
                      ],
                    ),
                  ),
                Container(
                  color: Colors.white,
                  child: InputBar(onSendMessage: handleSend),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
