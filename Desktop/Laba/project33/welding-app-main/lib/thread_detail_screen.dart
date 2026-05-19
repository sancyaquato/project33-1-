import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ThreadDetailScreen extends StatefulWidget {
  final String threadTitle;
  final List<String> initialMessages;

  const ThreadDetailScreen({super.key, required this.threadTitle, required this.initialMessages});

  @override
  State<ThreadDetailScreen> createState() => _ThreadDetailScreenState();
}

class _ThreadDetailScreenState extends State<ThreadDetailScreen> {
  // Список сообщений с четкой типизацией <String, dynamic>
  late List<Map<String, dynamic>> _messages;
  final TextEditingController _msgController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _messages = widget.initialMessages.map((m) => <String, dynamic>{
      'text': m,
      'image': null,
      'nickname': 'Участник',
    }).toList();
  }

  // 1. Вспомогательный метод для открытия фото во весь экран
  void _showFullScreenImage(String imagePath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent, // Прозрачный фон вокруг фото
        insetPadding: const EdgeInsets.all(10), // Отступы от краев экрана
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            // Сама фотография
            InteractiveViewer( // Позволяет зумить (щипать) пальцами!
              panEnabled: true,
              minScale: 0.5,
              maxScale: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.contain, // Вместить фото целиком
                ),
              ),
            ),
            // Кнопка закрытия
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (image != null) {
      setState(() {
        _messages.add(<String, dynamic>{
          'text': null,
          'image': image.path,
          'nickname': 'Вы (Сварщик)',
        });
      });
    }
  }

  void _sendMessage() {
    if (_msgController.text.isNotEmpty) {
      setState(() {
        _messages.add(<String, dynamic>{
          'text': _msgController.text,
          'image': null,
          'nickname': 'Вы (Сварщик)',
        });
        _msgController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(title: Text(widget.threadTitle, style: const TextStyle(fontSize: 16))),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(msg['nickname'] ?? 'Участник', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.orange)),
                        const SizedBox(height: 5),
                        if (msg['text'] != null) Text(msg['text']),
                        
                        // ОБНОВЛЕННЫЙ БЛОК ОТОБРАЖЕНИЯ КАРТИНКИ
                        if (msg['image'] != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: GestureDetector( // Ловит нажатия!
                              onTap: () => _showFullScreenImage(msg['image']), // Вызываем метод просмотра
                              child: Hero( // Добавляет плавную анимацию перехода!
                                tag: msg['image'], // Уникальный тег для каждого фото
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    File(msg['image']),
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Панель ввода (без изменений)
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
            child: Row(
              children: [
                IconButton(icon: const Icon(Icons.add_a_photo, color: Colors.blueGrey), onPressed: _pickImage),
                Expanded(
                  child: TextField(
                    controller: _msgController,
                    decoration: const InputDecoration(hintText: 'Введите сообщение...', border: InputBorder.none),
                  ),
                ),
                IconButton(icon: const Icon(Icons.send, color: Colors.blue), onPressed: _sendMessage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}