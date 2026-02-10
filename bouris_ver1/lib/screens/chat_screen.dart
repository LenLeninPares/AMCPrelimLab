import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';
import '../services/gemini_service.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = [];
  final ScrollController scrollController = ScrollController();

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
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> handleSend(String text) async {
    addMessage(text, true); // User message

    // 🔥 LOADING
    addMessage('🤖 AI Thinking...', false);

    try {
      // 🔥 REAL GEMINI CALL
      final aiResponse = await GeminiService.sendMessage(text);

      // Remove loading message
      setState(() {
        messages.removeLast(); // Remove "AI Thinking..."
      });

      addMessage(aiResponse, false); // Real response
    } catch (e) {
      setState(() {
        messages.removeLast(); // Remove loading
      });
      addMessage('❌ Error: $e', false);
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'BOURISS_OS [V1.0]',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'monospace', // Standard robotic/terminal font
            letterSpacing: 2.0,      // Spaced out like digital text
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.pink[300],
        elevation: 0,
        centerTitle: true, // Optional: centered titles look more like a console
      ),
      body: Stack(
        children: [
          // 1. Background
          Container(color: Colors.pink[100]),


          // 3. Chat Content
          Column(
            children: [

              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  reverse: true,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    return MessageBubble(
                      message: messages[messages.length - 1 - index],
                    );
                  },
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
    );
  }
}