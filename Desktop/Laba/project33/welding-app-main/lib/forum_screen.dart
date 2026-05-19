import 'package:flutter/material.dart';
import 'thread_detail_screen.dart';

class ForumScreen extends StatefulWidget {
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  // Динамический список тем
  final List<Map<String, dynamic>> _forumThreads = [
    {
      'nickname': 'WeldMaster',
      'title': 'Основы сварки электродом',
      'messages': ['Посоветуйте хорошие электроды для новичка.'],
    },
  ];
  
  final TextEditingController _titleController = TextEditingController();

  void _addThread() {
    if (_titleController.text.isNotEmpty) {
      setState(() {
        _forumThreads.add({
          'nickname': 'Вы (Сварщик)', // Позже подтянем из личного кабинета
          'title': _titleController.text,
          'messages': [],
        });
        _titleController.clear();
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Форум: Обсуждения')),
      body: ListView.builder(
        itemCount: _forumThreads.length,
        itemBuilder: (context, index) {
          final thread = _forumThreads[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.forum, color: Colors.blue),
              title: Text(thread['title']),
              subtitle: Text('Автор: ${thread['nickname']}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // ПЕРЕХОД ВНУТРЬ ЧАТА
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ThreadDetailScreen(
                      threadTitle: thread['title'],
                      initialMessages: List<String>.from(thread['messages']),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showCreateThreadDialog(),
      ),
    );
  }

  void _showCreateThreadDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Новая тема'),
        content: TextField(
          controller: _titleController,
          decoration: const InputDecoration(hintText: 'Введите название чата'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Отмена')),
          ElevatedButton(onPressed: _addThread, child: const Text('Создать')),
        ],
      ),
    );
  }
}