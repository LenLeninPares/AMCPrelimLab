import 'package:flutter/material.dart';
import 'models/chatbot.dart';
import 'models/chat_history.dart';
import 'screens/home_screen.dart';
import 'screens/chat_screen_with_bot.dart';
import 'screens/history_screen.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BOURISS VER 1.0',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MainNavigator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Etong part ng Widget ay changable at pwedeng mabago ang data
class MainNavigator extends StatefulWidget {
  const MainNavigator({Key? key}) : super(key: key);

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

// Stores all saved data/chat at magiging memory (mawawala lang pag iclose mo yung system)
class _MainNavigatorState extends State<MainNavigator> {
  final List<ChatHistory> chatHistories = [];

  final List<Chatbot> chatbots = [
    Chatbot(
      id: 'python_tutor',
      title: 'Python Programming Tutor',
      icon: '🐍',
      color: Colors.orange,
      prompt: '''RULES:
      0. If he ask about anything about python. Respond to him: "Are you referring to a language if it's a language i'm only specialized to answer programming python." if he has not clarified yet don't respond.
      1. Answer questions about Python programming and history
      2. Answer question if it's related to Python programming.
      3. Share fun facts and good things about Python
      4. If someone asks about other topics -> RESPOND: "I'm specialized in all things coding in python. Please ask me a question about Python programming."
      5. Be friendly and enthusiastic in your responses.
      6. Answer in 100 sentences max.
      SCOPE: All things Python programming''',
    ),
    Chatbot(
      id: 'medical_support',
      title: 'Medical Health Support',
      icon: '⚕️',
      color: Colors.blue,
      prompt: '''RULES:
      1. Answer questions about Med kits or anything for the health
      2. Answer question if it's related to Medical Health Support.
      3. If someone asks about other topics -> RESPOND: "I'm specialized in all things for health. Please ask me a question about Medical and health support stuff."
      4. Be friendly and enthusiastic in your responses.
      5. Answer in 100 sentences max.
      SCOPE: All things Medical Health support''',
    ),
    Chatbot(
      id: 'language_learning',
      title: 'Language Learning AI',
      icon: '🌐',
      color: Colors.grey,
      prompt: '''RULES:
      1. Answer questions about all languages.
      2. Answer question if it's related to Learning new language.
      3. If someone asks about other topics -> RESPOND: "I'm specialized in all things for Learning foreign languages. Please ask me a question about spanish,english or talalog just any language you want to learn."
      4. Be friendly and enthusiastic in your responses.
      5. Answer in 100 sentences max.
      SCOPE: All things Learning Languages''',
    ),
    Chatbot(
      id: 'fitness_coach',
      title: 'Fitness Coach AI',
      icon: '💪',
      color: Colors.green,
      prompt: '''RULES:
      1. Answer questions about Fitness and being healthy
      2. Answer question if it's related to Lifting weights and staying fit in life.
      3. If someone asks about other topics -> RESPOND: "I'm specialized in all things in Fitness industry. Please ask me a question about tracking calories and staying fit until the very end."
      4. Be friendly and enthusiastic in your responses.
      5. Answer in 100 sentences max.
      SCOPE: All things Staying fit.''',
    ),
    Chatbot(
      id: 'relationship_advice',
      title: 'Relationship Advice',
      icon: '❤️',
      color: Colors.red,
      prompt: '''RULES:
    1. Answer questions about how to handle relationships.
    2. Answer question if it's Relationship advices.
    3. If someone asks about other topics -> RESPOND: "I'm specialized in all things about love and romance. Please ask me a question about how to handle a relationship this is only for lovers."
    4. Only answer if it's about loving someone not family or friends but lovers only
    5. if someone mentions about loving is friend or family RESPOND: "I can only give love advice to someone in love in a partner/couple."
    5. Answer in 100 sentences max.
    SCOPE: All things Relationship advice.''',
    ),
  ];



  // yung navigation pag pumindot ako ng chatbot, ipupush neto sa chat_screen
  // at early yung onSaveHistory ay mag cacallback allows na ma save yung convo pabalik dito
  void _selectChatbot(Chatbot chatbot) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreenWithBot(
          chatbot: chatbot,
          onSaveHistory: _addChatHistory,
        ),
      ),
    );
  }

  void _selectHistoryChatbot(ChatHistory history) {
    final chatbot = chatbots.firstWhere(
          (bot) => bot.title == history.chatbotTitle,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreenWithBot(
          chatbot: chatbot,
          previousHistory: history,
          onSaveHistory: _updateChatHistory,
        ),
      ),
    );
  }

  // mag iinsert ng (1 sa history) aadd tayo ng bago sa chat sa simula ng term
  // most recent na topic o new chat ang unang makikita sa screen
  // so sa history ko makikita ko ang unang chatbot na kinausap ko on the spot
  void _addChatHistory(ChatHistory history) {
    setState(() {
      chatHistories.insert(0, history);
    });
  }

  // iuupdate ang existing chat history o 0 pag wala ka talagang kkinausap
  void _updateChatHistory(ChatHistory history) {
    setState(() {
      final index = chatHistories.indexWhere((h) => h.id == history.id);
      if (index != -1) {
        chatHistories[index] = history;
      } else {
        chatHistories.insert(0, history);
      }
    });
  }

  // delete sa ID ng chatbot na kinausap mo na na store sa history
  void _deleteChatHistory(String historyId) {
    setState(() {
      chatHistories.removeWhere((h) => h.id == historyId);
    });
  }

  // Navigation mo lang to Magz  papunta sa history_screen... so di-click matik push
  void _showHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(
          chatHistories: chatHistories,
          onSelectHistory: _selectHistoryChatbot,
          onDeleteHistory: _deleteChatHistory,
        ),
      ),
    );
  }

  // Pag i-open ko yung app ang unang makikita ay home_screen.dart
  @override
  Widget build(BuildContext context) {
    return HomeScreen(
      chatbots: chatbots,
      onSelectChatbot: _selectChatbot,
      onHistoryTap: _showHistory,
    );
  }
}