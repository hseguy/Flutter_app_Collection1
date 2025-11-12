import "package:flutter/material.dart";

import "chats.dart";

class conversation extends StatefulWidget {
  const conversation({super.key});

  @override
  State<conversation> createState() => _conversationState();
}

class _conversationState extends State<conversation> {
  
  Widget _buildConversationItem(String name, String? status) {
    return ListTile(
      leading: const CircleAvatar(
        child: Icon(Icons.person),
      ),
      title: Text(name),
      subtitle: status != null ? Text(status) : null,
    );
  }

  converstaionlistitem(){
    return Expanded(
      flex: 1,
      child: Container(
        child: Column(
          children: [
            // Title
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Conversations',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Conversations List
            Expanded(
              child: ListView(
                children: [
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder:(context)=>const chats(),
                          ),
                      );
                    },
                    child: _buildConversationItem(
                      'Ashish Pathak',
                      'New Conversation',
                    ),
                  ),
                  const Divider(height: 1),
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder:(context)=>const chats(),
                          ),
                      );
                    },
                    child: _buildConversationItem(
                      'Season Maharjan',
                      '3 unread message',
                    ),
                  ),
                  const Divider(height: 1),
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder:(context)=>const chats(),
                          ),
                      );
                    },
                    child: _buildConversationItem(
                      'Bachan Ghimire',
                      null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Left Panel - Conversations List
          converstaionlistitem(),
          // Right Panel - Conversation Content
        ],
      ),
    );
  }
}
