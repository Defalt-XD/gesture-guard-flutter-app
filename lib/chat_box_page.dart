// Import Flutter material package and services for clipboard
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For Clipboard functionality

// ChatBoxPage is a stateful widget for a chat interface
class ChatBoxPage extends StatefulWidget {
  const ChatBoxPage({super.key});

  @override
  ChatBoxPageState createState() => ChatBoxPageState();
}

// State class for ChatBoxPage
class ChatBoxPageState extends State<ChatBoxPage> {
  final TextEditingController _controller =
      TextEditingController(); // Controller for message input
  final List<Map<String, String?>> _messages = []; // List of chat messages

  final String userName = "Mine"; // User's name
  final String modelName = "ChatBot AI"; // AI model's name
  String? _replyToMessage; // Message being replied to

  // Send a message and get a custom response
  void _sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add({
        'sender': userName,
        'message': text,
        'profile': 'user',
        'replyTo': _replyToMessage,
      });
      _replyToMessage = null;
    });
    _controller.clear();

    // Get custom response synchronously
    final customReply = _getCustomResponse(text);
    setState(() {
      _messages.add({
        'sender': modelName,
        'message': customReply,
        'profile': 'model',
      });
    });
  }

  // Return a custom answer for known questions, or a default fallback
  String _getCustomResponse(String userMessage) {
    final q = userMessage.trim().toLowerCase();
    // Add your custom Q&A pairs here
    if (q.contains('hello') || q.contains('hi')) {
      return 'Hello! How can I help you today?';
    } else if (q.contains('how are you')) {
      return 'I am just a bot, but I am here to help you!';
    } else if (q.contains('step') || q.contains('steps')) {
      return 'You can track your steps using the Step Counter feature.';
    } else if (q.contains('profile')) {
      return 'You can view and edit your profile from the Profile page.';
    } else if (q.contains('goal')) {
      return 'Set your activity goals in the Activity Goals section.';
    } else if (q.contains('analysis')) {
      return 'Check the Activity Analysis page for your performance stats.';
    } else if (q.contains('logout')) {
      return 'To logout, use the logout button in the app menu.';
    } else if (q.contains('help')) {
      return 'Ask me about steps, goals, analysis, or profile!';
    }
    // Default fallback
    return 'Sorry, I do not understand. Please ask about steps, goals, analysis, or profile.';
  }

  // Method to show options on long press
  void _showMessageOptions(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Select an option'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.delete),
                title: Text('Delete'),
                onTap: () {
                  _deleteMessage(index);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.copy),
                title: Text('Copy'),
                onTap: () {
                  _copyMessage(index);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.info),
                title: Text('Info'),
                onTap: () {
                  _showMessageInfo(index);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Method to delete message
  void _deleteMessage(int index) {
    setState(() {
      _messages.removeAt(index);
    });
  }

  // Method to copy message
  void _copyMessage(int index) {
    final message = _messages[index]['message'];
    if (message != null) {
      Clipboard.setData(ClipboardData(text: message));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Message copied to clipboard')),
      );
    }
  }

  // Method to show message info
  void _showMessageInfo(int index) {
    final message = _messages[index]['message'];
    final sender = _messages[index]['sender'];
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Message Info'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Sender: $sender'),
              SizedBox(height: 8),
              Text('Message: $message'),
              SizedBox(height: 8),
              Text(
                  'Sent at: ${DateTime.now()}'), // You can use actual timestamp if available
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat Box'),
        backgroundColor: Colors.teal,
        actions: [
          PopupMenuButton<String>(
            onSelected: (String value) {
              switch (value) {
                case 'Settings':
                  // Add settings navigation
                  break;
                case 'Chat Settings':
                  // Add chat settings navigation
                  break;
              }
            },
            itemBuilder: (BuildContext context) {
              return {'Settings', 'Chat Settings'}.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'Assets/images/chat_box.jpg'), // Change this to your image path
            fit: BoxFit.cover, // Makes the image cover the whole screen
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  final isUser = message['profile'] == 'user';
                  return GestureDetector(
                    onLongPress: () => _showMessageOptions(index),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 5.0, horizontal: 10.0),
                      child: Row(
                        mainAxisAlignment: isUser
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          if (!isUser)
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.grey,
                              child: Text(
                                message['sender']?.substring(0, 1) ?? 'A',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                          Flexible(
                            child: Container(
                              margin:
                                  const EdgeInsets.only(left: 10, right: 10),
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: isUser
                                      ? [Colors.blueAccent, Colors.blue]
                                      : [Colors.tealAccent, Colors.teal],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: isUser
                                    ? BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20),
                                        bottomLeft: Radius.circular(20),
                                      )
                                    : BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20),
                                        bottomRight: Radius.circular(20),
                                      ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 4,
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: isUser
                                    ? CrossAxisAlignment.end
                                    : CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 5),
                                  Text(
                                    message['message'] ?? 'No message',
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: isUser
                                            ? Colors.white
                                            : Colors.black87),
                                    softWrap: true,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (isUser)
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.blue,
                              child: Text(
                                message['sender']?.substring(0, 1) ?? 'A',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            if (_replyToMessage != null)
              Container(
                color: Colors.grey[300],
                padding: EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Replying to: $_replyToMessage',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () {
                        setState(() {
                          _replyToMessage = null;
                        });
                      },
                    ),
                  ],
                ),
              ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Type your message...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send),
                    onPressed: () {
                      _sendMessage(_controller.text);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
