import 'package:flutter/material.dart';
import '../models/chat_history.dart';

class HistoryScreen extends StatefulWidget {
  final List<ChatHistory> chatHistories;
  final Function(ChatHistory) onSelectHistory;
  final Function(String) onDeleteHistory;

  const HistoryScreen({
    Key? key,
    required this.chatHistories,
    required this.onSelectHistory,
    required this.onDeleteHistory,
  }) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // Create a local, mutable copy of the chat history list.
  late List<ChatHistory> _localChatHistories;

  @override
  void initState() {
    super.initState();
    // Initialize the local list with the list passed from the parent widget.
    _localChatHistories = List.from(widget.chatHistories);
  }

  // Function to handle the deletion locally.
  void _handleDelete(String historyId) {
    // Call the original delete function from the parent to handle persistent storage.
    widget.onDeleteHistory(historyId);

    // Update the local state to reflect the deletion in the UI immediately.
    setState(() {
      _localChatHistories.removeWhere((history) => history.id == historyId);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Chat History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pink[300],
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(color: Colors.pink[100]),

          // Large smiley in history screen
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Center(
                child: Icon(
                  Icons.sentiment_satisfied_alt,
                  size: 300,
                  color: Colors.black.withOpacity(0.0676), // Use withOpacity for clarity
                ),
              ),
            ),
          ),

          // Content
          // Use the local list for building the UI.
          _localChatHistories.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history, size: 80, color: Colors.grey),
                SizedBox(height: 20),
                Text(
                  'No chat history yet',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          )
              : ListView.builder(
            padding: EdgeInsets.only(top: 20),
            // Use the length of the local list.
            itemCount: _localChatHistories.length,
            itemBuilder: (context, index) {
              // Get the history item from the local list.
              final history = _localChatHistories[index];
              return Card(
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                child: ListTile(
                  leading: Text(
                    history.chatbotIcon,
                    style: TextStyle(fontSize: 32),
                  ),
                  title: Text(
                    history.chatbotTitle,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4),
                      Text(
                        history.formattedTime,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      SizedBox(height: 4),
                      Text(
                        history.firstMessage,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) => AlertDialog(
                          title: Text('Delete Chat History'),
                          content: Text(
                            'Are you sure you want to delete this chat history with ${history.chatbotTitle}?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                // Call the new local handler function.
                                _handleDelete(history.id);
                                Navigator.pop(context);
                              },
                              child: Text(
                                'Delete',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  onTap: () => widget.onSelectHistory(history),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
