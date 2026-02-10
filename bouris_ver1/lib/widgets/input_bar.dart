import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Function (String) onSendMessage;

  const InputBar({
    Key? key, required this.onSendMessage
  }) : super(key : key);

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final TextEditingController _textController = TextEditingController();
  bool _showEmojiPicker = false;
  String? _selectedEmoji;

  static const List<String> emojis = [
    '😀', '😃', '😄', '😁', '😆', '😅', '😂', '🤣',
    '😊', '😇', '🙂', '😍', '🥰', '😘', '😗', '😚',
    '🤧', '🤬', '🤡', '👍', '🤝', '💪', '🦾', '🐶',
    '🐱', '🐭', '🐹', '🐰', '🐼', '🐨', '🐯', '😙',
    '❤️', '🧡', '💛', '💚', '💙', '💜', '🎉', '🎊',
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _textController.text.trim();
    if(text.isNotEmpty) {
      widget.onSendMessage(text);
      _textController.clear();
      setState(() {
        _showEmojiPicker = false;
      });
    }
  }

  void _addEmoji(String emoji) {
    final text = _textController.text;
    final selection = _textController.selection;
    final newText = selection.isValid
        ? text.replaceRange(selection.start, selection.end, emoji)
        : text + emoji;
    _textController.text = newText;
    final pos = (selection.isValid ? selection.start : newText.length);
    _textController.selection = TextSelection.collapsed(offset: pos + emoji.length);

    // show selection highlight briefly
    setState(() {
      _selectedEmoji = emoji;
    });
    Future.delayed(Duration(milliseconds: 220), () {
      if (mounted) {
        setState(() {
          _selectedEmoji = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double maxAllowed = MediaQuery.of(context).size.height * 0.3; // 30% of screen
    final int crossAxis = 8;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_showEmojiPicker)
          Container(
            color: Colors.grey[100],
            height: maxAllowed,
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: GridView.builder(
              itemCount: emojis.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxis,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
              ),
              itemBuilder: (context, index) {
                final e = emojis[index];
                final isSelected = _selectedEmoji == e;
                return GestureDetector(
                  onTap: () => _addEmoji(e),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.pink[100] : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      e,
                      style: TextStyle(fontSize: 26, color: Colors.pink),
                    ),
                  ),
                );
              },
            ),
          ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.emoji_emotions, color: Colors.pink),
                onPressed: () {
                  setState(() {
                    _showEmojiPicker = !_showEmojiPicker;
                  });
                },
              ),
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: InputDecoration(
                    hintText: 'Type your message...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  onSubmitted: (value) => _sendMessage(),
                ),
              ),
              SizedBox(width: 8),
              FloatingActionButton(
                onPressed: _sendMessage,
                mini: true,
                backgroundColor: Colors.pink,
                child: Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }
}