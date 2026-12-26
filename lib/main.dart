Dart

import 'package:flutter/material.dart';

void main() {
  runApp(const MareyukiApp());
}

class MareyukiApp extends StatelessWidget {
  const MareyukiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MAREYUKI AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF10101A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF9B72FF),
        ),
      ),
      home: const ChatPage(),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>[];

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(text);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF191727),
        title: const Text(
          'MAREYUKI AI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Icon(Icons.auto_awesome, color: Color(0xFFB99AFF)),
          SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.smart_toy,
                  size: 75,
                  color: Color(0xFFB99AFF),
                ),
                SizedBox(height: 12),
                Text(
                  'Hello, I am Mareyuki.',
                  style: TextStyle(fontSize: 21),
                ),
                Text(
                  'Your personal AI assistant',
                  style: TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF55418A),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(messages[index]),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Message Mareyuki...',
                      filled: true,
                      fillColor: const Color(0xFF242333),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(
                    Icons.send,
                    color: Color(0xFFB99AFF),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
