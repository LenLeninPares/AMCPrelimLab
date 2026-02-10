// Import ng chatbot na makikita sa HomeScreen
import 'package:flutter/material.dart';
import '../models/chatbot.dart';

// Receives chatbot list at mag cacallback sa functions ng parent class
class HomeScreen extends StatefulWidget {
  // names icons at itsura at function ng ChatBots
  final List<Chatbot> chatbots;
  // tinatawag pag pumili ka ng chat
  final Function(Chatbot) onSelectChatbot;
  // mag shshow o mag nanavigate sa HistoryScreen
  final Function() onHistoryTap;

  // default lahat ng nasa class HomeScreen extends ay nirerequired natin na makita
  // sa history
  const HomeScreen({
    Key? key,
    required this.chatbots,
    required this.onSelectChatbot,
    required this.onHistoryTap,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// UI ng HomeScreen since Widget build na tayo sa Top Bar appBar: AppBar
//
class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'BOURISS VER 1.0',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
                letterSpacing: 6.0,
                fontSize: 18,
              ),
            ),
            SizedBox(width: 8),
            // Small black smiley to the right of the title text
            Icon(
              Icons.sentiment_satisfied_alt,
              color: Colors.black,
              size: 30,
            ),
          ],
        ),
        backgroundColor: Colors.pink[300],
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.history),
            onPressed: widget.onHistoryTap,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background
          Container(color: Colors.pink[100]),

          // Main content
          Column(
            children: [
              // Welcome text
              Padding(
                padding: const EdgeInsets.only(top: 30.0, bottom: 12.0),
                child: Text(
                  'Choose Your AI Assistant',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                    letterSpacing: -1.0,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.pink.withValues(alpha: 0.3),
                        offset: Offset(2.0, 2.0),
                      ),
                    ],
                  ),
                ),
              ),

              // Chatbots stacked vertically (no scrolling). Each takes equal space.
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Column(
                    children: List.generate(widget.chatbots.length, (index) {
                      final chatbot = widget.chatbots[index];
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: GestureDetector(
                            onTap: () => widget.onSelectChatbot(chatbot),
                            child: Card(
                              elevation: 8,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              color: chatbot.color.withValues(alpha: 0.9),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                    child: Text(
                                      chatbot.icon,
                                      style: TextStyle(fontSize: 48),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      chatbot.title,
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),

              // Pixelated character at bottom
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: SizedBox(
                  height: 100,
                  child: _PixelatedCharacterSimple(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PixelatedCharacterSimple extends StatefulWidget {
  @override
  State<_PixelatedCharacterSimple> createState() =>
      _PixelatedCharacterSimpleState();
}

class _PixelatedCharacterSimpleState extends State<_PixelatedCharacterSimple>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _offsetAnimation = Tween<double>(begin: 0, end: 15).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offsetAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _offsetAnimation.value),
          child: Center(
            child: Container(
              width: 50,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Stack(
                children: [
                  // Head
                  Positioned(
                    top: 0,
                    left: 10,
                    child: Container(
                      width: 30,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.pink,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 6,
                            left: 6,
                            child: Container(width: 4, height: 4,
                                color: Colors.black),
                          ),
                          Positioned(
                            top: 6,
                            right: 6,
                            child: Container(width: 4, height: 4,
                                color: Colors.black),
                          ),
                          Positioned(
                            bottom: 5,
                            left: 7,
                            child: Container(width: 16, height: 2,
                                color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Body
                  Positioned(
                    top: 28,
                    left: 8,
                    child: Container(
                      width: 34,
                      height: 22,
                      decoration: BoxDecoration(
                        color: Colors.pink[300],
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                    ),
                  ),
                  // Left arm
                  Positioned(
                    top: 30,
                    left: 0,
                    child: Container(width: 8, height: 16,
                        decoration: BoxDecoration(
                          color: Colors.pinkAccent,
                          border: Border.all(color: Colors.black, width: 1),
                        )),
                  ),
                  // Right arm
                  Positioned(
                    top: 30,
                    right: 0,
                    child: Container(width: 8, height: 16,
                        decoration: BoxDecoration(
                          color: Colors.pinkAccent,
                          border: Border.all(color: Colors.black, width: 1),
                        )),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
