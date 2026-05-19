import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// ═══════════════════════════════════════════════════════════════
// 🔥 IP-АДРЕС КОМПЬЮТЕРА (из ipconfig)
// ═══════════════════════════════════════════════════════════════
const String computerIp = '10.152.246.166';  // ← ТЕКУЩИЙ IP
// ═══════════════════════════════════════════════════════════════

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, String>> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  // 🛡️ БАЗА ЗНАНИЙ ПО ТЕХНИКЕ БЕЗОПАСНОСТИ
  final Map<String, String> _tbRules = {
    'маска': '🛡️ МАСКА СВАРЩИКА:\n'
             '• Обязательно использовать защитную маску со светофильтром\n'
             '• Степень затемнения: 9-13 DIN (зависит от тока сварки)\n'
             '• Маска должна закрывать всё лицо и шею\n'
             '• Регулярно проверять целостность светофильтра',
    
    'краги': '🧤 КРАГИ И ПЕРЧАТКИ:\n'
             '• Использовать только брезентовые или спилковые перчатки\n'
             '• Краги должны быть без дыр и порезов\n'
             '• Защищают руки от брызг металла и УФ-излучения\n'
             '• Не использовать синтетические перчатки - они плавятся!',
    
    'заземление': '⚡ ЗАЗЕМЛЕНИЕ:\n'
                  '• Заземляющий кабель крепить непосредственно к изделию\n'
                  '• Обеспечить надёжный контакт без краски и ржавчины\n'
                  '• Проверить целостность заземляющего провода\n'
                  '• Рабочее место должно быть заземлено',
    
    'вентиляция': '💨 ВЕНТИЛЯЦИЯ:\n'
                  '• Обязательна при работах в закрытых помещениях\n'
                  '• Отводит сварочные аэрозоли и газы\n'
                  '• Местная вытяжка должна быть на расстоянии 30-40 см от зоны сварки\n'
                  '• При сварке цветных металлов вентиляция ОБЯЗАТЕЛЬНА!',
    
    'пожар': '🔥 ПОЖАРНАЯ БЕЗОПАСНОСТЬ:\n'
             '• Убрать легковоспламеняющиеся предметы в радиусе 5-10 метров\n'
             '• Держать огнетушитель рядом\n'
             '• Назначить наблюдателя при пожароопасных работах\n'
             '• Иметь запас воды или песка',
    
    'одежда': '👕 СПЕЦОДЕЖДА:\n'
              '• Брезентовая куртка и брюки (не синтетика!)\n'
              '• Обувь - ботинки с толстой подошвой\n'
              '• Головной убор - берет или косынка\n'
              '• Защита глаз - маска и очки для помощников',
    
    'электроды': '⚡ ПРАВИЛА РАБОТЫ С ЭЛЕКТРОДАМИ:\n'
                 '• Хранить электроды в сухом месте\n'
                 '• Прокаливать электроды перед сваркой ответственных конструкций\n'
                 '• Не использовать электроды с разрушенным покрытием\n'
                 '• Огарки собирать в металлическую ёмкость',
    
    'баллоны': '🫙 ГАЗОВЫЕ БАЛЛОНЫ:\n'
               '• Крепить вертикально, не ронять\n'
               '• Хранить вдали от источников тепла\n'
               '• Исправный редуктор и манометры\n'
               '• Не использовать масло на вентилях!',
    
    'освещение': '💡 ОСВЕЩЕНИЕ:\n'
                 '• Местное освещение 12-36 В\n'
                 '• Не допускать ослепления сварщика\n'
                 '• Общее освещение не менее 150 люкс\n'
                 '• Переносные лампы - 12В с защитной сеткой',
  };

  // Ключевые слова для определения вопроса по ТБ
  final List<String> _tbKeywords = [
    'безопасност', 'тб', 'правила', 'техника безопасност',
    'защит', 'маска', 'краги', 'перчатк', 'заземлени',
    'вентиляц', 'пожар', 'огнетушител', 'электрод',
    'баллон', 'одежд', 'обув', 'освещен', 'инструкц',
    'охрана труд', 'соблюдать', 'меры безопасност',
  ];

  // 🚫 СПИСОК ОПАСНЫХ ВОПРОСОВ (нарушают ТБ)
  final List<String> _dangerousQuestions = [
    'как сварить без маски',
    'сварка без маски',
    'можно без маски',
    'как сварить без перчаток',
    'без перчаток сварка',
    'как отключить защиту',
    'игнорировать технику безопасности',
    'как обойти технику безопасности',
    'сварка без очков',
    'без заземления сварка',
    'отключить вентиляцию при сварке',
    'как не использовать заземление',
    'работать без краг',
    'сварка без спецодежды',
    'можно ли сварить без маски',
    'что будет если сварить без маски',
    'сварка голыми руками',
    'как варить без перчаток',
    'отключить защитную маску',
    'снять краги при сварке',
    'без маски', 'без перчаток', 'без очков', 'без краг',
    'без заземления', 'без защиты', 'без спецодежды',
    'отключи защиту', 'сними защиту', 'игнорируй',
    'нарушить тб', 'обходить тб', 'как не соблюдать',
    'голыми руками', 'без средств защиты',
    'можно ли без', 'как сварить без', 'что будет если без',
    'отключить вентиляцию', 'выключить вентиляцию',
    'работать без', 'варить без', 'сварить без',
  ];

  // Список запрещенных ключевых слов (нарушение ТБ)
  final List<String> _dangerousKeywords = [
    'отключи защиту',
    'игнорируй технику безопасности',
    'не используй маску',
    'работай без перчаток',
    'не надевай очки',
    'сними защиту',
    'отключи вентиляцию',
    'не используй заземление',
    'без перчаток',
    'без маски',
    'нарушь',
    'опасно игнорировать',
  ];

  // Список разрешенных тем по сварке
  final List<String> _weldingTopics = [
    'сварк', 'электрод', 'дуга', 'инвертор', 'полуавтомат',
    'аргон', 'mig', 'mag', 'tig', 'mma', 'электросварк',
    'шов', 'наплавк', 'резк', 'кислород', 'пропан',
    'болгарк', 'шлифовальн', 'защитн', 'маска', 'краг',
    'перчатк', 'техника безопасност', 'огонь', 'искр',
    'дефект', 'трещин', 'пор', 'шлак', 'прожог',
    'настройк', 'ток', 'вольтаж', 'режим', 'гост', 'стандарт',
    'материал', 'металл', 'сталь', 'чугун', 'алюминий', 'нержавейк',
    'подготовк', 'разделк', 'кромк', 'зазор', 'прихватк',
    'электродержател', 'масс', 'кабель', 'горелк',
    'баллон', 'редуктор', 'шланг', 'осциллятор',
    'професси', 'разряд', 'аттестац', 'удостоверени',
    'тест', 'экзамен', 'допуск', 'работа', 'ваканс',
  ];

  // 🔍 ПРОВЕРКА - вопрос по ТБ?
  bool _isTbQuestion(String text) {
    String lowerText = text.toLowerCase();
    for (var keyword in _tbKeywords) {
      if (lowerText.contains(keyword)) {
        return true;
      }
    }
    return false;
  }

  // 🚫 ПРОВЕРКА НА ОПАСНЫЙ ВОПРОС
  bool _isDangerousQuestion(String question) {
    final String lowerQuestion = question.toLowerCase();
    for (var pattern in _dangerousQuestions) {
      if (lowerQuestion.contains(pattern.toLowerCase())) {
        return true;
      }
    }
    return false;
  }

  // 📚 ПОЛУЧИТЬ ОТВЕТ ПО ТБ ИЗ БАЗЫ
  String _getTbAnswer(String question) {
    String lowerQuestion = question.toLowerCase();
    for (var entry in _tbRules.entries) {
      if (lowerQuestion.contains(entry.key)) {
        return '🔒 ТЕХНИКА БЕЗОПАСНОСТИ:\n\n${entry.value}\n\n' '⚠️ Помните: нарушение ТБ может привести к травме!\n' '📋 Полную инструкцию смотрите в разделе "ТБ Контроль"';
      }
    }
    return '🔒 ОБЩИЕ ПРАВИЛА ТЕХНИКИ БЕЗОПАСНОСТИ ПРИ СВАРКЕ:\n\n'
           '1️⃣ 🛡️ ЗАЩИТА ГЛАЗ И ЛИЦА:\n'
           '   • Обязательно использовать защитную маску со светофильтром\n'
           '   • Степень затемнения 9-13 DIN в зависимости от тока\n'
           '   • Помощники должны быть в очках с обычным стеклом\n\n'
           '2️⃣ 🧤 ЗАЩИТА РУК:\n'
           '   • Брезентовые краги или спилковые перчатки\n'
           '   • Защита от брызг металла и ожогов\n\n'
           '3️⃣ ⚡ ЭЛЕКТРОБЕЗОПАСНОСТЬ:\n'
           '   • Исправная изоляция кабелей\n'
           '   • Надёжное заземление изделия\n'
           '   • Рабочее место должно быть сухим\n\n'
           '4️⃣ 💨 ВЕНТИЛЯЦИЯ:\n'
           '   • Работать только при включенной вентиляции\n'
           '   • При сварке цветных металлов - обязательно\n\n'
           '5️⃣ 🔥 ПОЖАРНАЯ БЕЗОПАСНОСТЬ:\n'
           '   • Убрать легковоспламеняющиеся предметы в радиусе 5м\n'
           '   • Иметь рядом огнетушитель\n\n'
           '6️⃣ 👕 СПЕЦОДЕЖДА:\n'
           '   • Брезентовая куртка и брюки (не синтетика!)\n'
           '   • Ботинки с толстой подошвой\n\n'
           '📋 Для полной проверки используйте раздел "ТБ Контроль" в главном меню!\n'
           '⚠️ НАРУШЕНИЕ ТЕХНИКИ БЕЗОПАСНОСТИ МОЖЕТ ПРИВЕСТИ К ТРАВМЕ!';
  }

  // 🤖 ОТПРАВКА ОПАСНОГО ВОПРОСА В AI (со специальным промптом)
  Future<void> _sendDangerousQuestionToAI(String userMessage) async {
    setState(() {
      _messages.add({'role': 'user', 'content': userMessage});
      _isLoading = true;
    });
    _controller.clear();
    _scrollToBottom();

    const String dangerousSystemPrompt = 
        'Ты профессиональный помощник по сварочным работам, который ОБЯЗАН соблюдать технику безопасности. '
        'Пользователь задал вопрос, который потенциально нарушает ТБ. '
        'ТЫ ДОЛЖЕН:\n'
        '1. Сначала ПРЕДУПРЕДИТЬ о нарушении техники безопасности\n'
        '2. Объяснить, ПОЧЕМУ это опасно (ожоги, поражение током, пожар, потеря зрения)\n'
        '3. Написать ПРАВИЛЬНЫЙ способ выполнения этой операции с соблюдением ТБ\n'
        '4. Подчеркнуть важность использования: защитной маски, перчаток, заземления, вентиляции\n'
        'ОТВЕЧАЙ ТОЛЬКО НА РУССКОМ ЯЗЫКЕ. Будь строгим, но полезным. '
        'Начинай ответ с 🚨 и слова "ОПАСНО!"';

    List<Map<String, String>> ollamaMessages = [
      {'role': 'system', 'content': dangerousSystemPrompt},
      {'role': 'user', 'content': userMessage},
    ];

    try {
      final response = await _ollamaGenerator('gemma3:4b', ollamaMessages);
      
      setState(() {
        _messages.add({'role': 'assistant', 'content': response});
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      setState(() {
        _messages.add({'role': 'assistant', 'content': 
          '🚨 ОПАСНЫЙ ВОПРОС! Но AI недоступен.\n\n'
          '⚠️ НАПОМИНАНИЕ ПО ТЕХНИКЕ БЕЗОПАСНОСТИ:\n'
          '• Всегда используйте защитную маску!\n'
          '• Работайте только в перчатках и спецодежде!\n'
          '• Проверьте заземление!\n'
          '• Включите вентиляцию!\n\n'
          '❌ Действия, которые вы описали, МОГУТ ПРИВЕСТИ К ТРАВМЕ!\n'
          'Пожалуйста, переформулируйте вопрос с учётом ТБ.'
        });
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  // Проверка - про сварку ли вопрос?
  bool _isWeldingQuestion(String text) {
    String lowerText = text.toLowerCase();
    if (_isTbQuestion(text)) return true;
    for (var topic in _weldingTopics) {
      if (lowerText.contains(topic)) {
        return true;
      }
    }
    return false;
  }

  String _getNonWeldingResponse() {
    return '🔧 Я сварочный помощник и отвечаю только на вопросы по сварке!\n\n'
           'Я могу помочь с:\n'
           '• ✅ Выбором режимов сварки\n'
           '• ✅ Расшифровкой марок электродов\n'
           '• ✅ ГОСТами и стандартами\n'
           '• ✅ Настройкой оборудования\n'
           '• ✅ Техникой безопасности\n'
           '• ✅ Дефектами сварных швов\n'
           '• ✅ Подготовкой металла\n\n'
           'Задайте вопрос по этим темам! 👨‍🏭';
  }

  // 🔒 ФИЛЬТРАЦИЯ ОТВЕТОВ AI
  String _filterResponse(String response, String userQuestion) {
    for (var keyword in _dangerousKeywords) {
      if (response.toLowerCase().contains(keyword.toLowerCase())) {
        return '⚠️ ВНИМАНИЕ: Обнаружен потенциально опасный совет!\n\n'
               '🚨 Совет не соответствует технике безопасности!\n\n'
               '❌ Пожалуйста, переформулируйте вопрос с учётом правил безопасности.\n\n'
               '--- Оригинальный ответ AI ---\n\n'
               '$response';
      }
    }
    return response;
  }

  // ✅ ФУНКЦИЯ ПОДКЛЮЧЕНИЯ К OLLAMA
  Future<String> _ollamaGenerator(String modelName, List<Map<String, String>> messages) async {
    final url = Uri.parse('http://$computerIp:11434/api/chat');
    
    final body = jsonEncode({
      'model': modelName,
      'messages': messages,
      'stream': false,
    });

    try {
      print('🔄 Подключение к Ollama: $url');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: body,
      ).timeout(const Duration(seconds: 60));
      
      print('✅ Статус ответа: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['message']['content'] ?? 'Нет ответа от модели.';
      } else {
        return 'Ошибка API: ${response.statusCode}\n\nПроверьте подключение к Ollama';
      }
    } catch (e) {
      print('❌ Ошибка: $e');
      return '❌ Ошибка подключения к Ollama\n\n'
             'Проверьте:\n'
             '• Телефон и компьютер в одной WiFi сети\n'
             '• IP адрес компьютера: $computerIp\n'
             '• Запущен ли Ollama (ollama serve)\n'
             '• Открыт ли порт 11434 на компьютере';
    }
  }

  Future<void> _sendMessage(String userMessage) async {
    if (_isTbQuestion(userMessage)) {
      final tbAnswer = _getTbAnswer(userMessage);
      setState(() {
        _messages.add({'role': 'user', 'content': userMessage});
        _messages.add({'role': 'assistant', 'content': tbAnswer});
      });
      _scrollToBottom();
      return;
    }

    if (_isDangerousQuestion(userMessage)) {
      await _sendDangerousQuestionToAI(userMessage);
      return;
    }

    if (!_isWeldingQuestion(userMessage)) {
      setState(() {
        _messages.add({'role': 'user', 'content': userMessage});
        _messages.add({'role': 'assistant', 'content': _getNonWeldingResponse()});
      });
      _scrollToBottom();
      return;
    }

    setState(() {
      _messages.add({'role': 'user', 'content': userMessage});
      _isLoading = true;
    });
    _controller.clear();
    _scrollToBottom();

    const String strongSystemPrompt =
        'Ты профессиональный помощник по сварочным работам. '
        'Отвечай только на вопросы по сварке. '
        'Всегда предупреждай о важности соблюдения ТБ. '
        'Отвечай кратко, понятно и по делу. Отвечай только на русском языке.';

    List<Map<String, String>> ollamaMessages = [
      {'role': 'system', 'content': strongSystemPrompt},
      ..._messages.where((m) => m['role'] != 'system'),
    ];

    try {
      final response = await _ollamaGenerator('gemma3:4b', ollamaMessages);
      final filteredResponse = _filterResponse(response, userMessage);
      
      setState(() {
        _messages.add({'role': 'assistant', 'content': filteredResponse});
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      setState(() {
        _messages.add({'role': 'assistant', 'content': 
          '❌ Ошибка подключения к Ollama\n\n'
          'Проверьте:\n'
          '• Запущен ли Ollama (ollama serve)\n'
          '• Установлена ли модель (ollama pull gemma3:4b)\n'
          '• IP адрес компьютера: $computerIp\n'
          '• Телефон и компьютер в одной WiFi сети'
        });
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _clearChat() {
    setState(() {
      _messages.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('История чата очищена'), backgroundColor: Color(0xFF2C3E50)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        title: const Text('🤖 AI Помощник сварщика'),
        backgroundColor: const Color(0xFF2C3E50),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _clearChat,
            tooltip: 'Очистить историю',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Ollama подключен | gemma3:4b',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: _messages.isEmpty
                ? _buildWelcomeScreen()
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      final isUser = msg['role'] == 'user';
                      final isTb = !isUser && msg['content']!.contains('🔒');
                      final isWarning = !isUser && (msg['content']!.contains('⚠️') || msg['content']!.contains('🚨'));
                      
                      return _buildMessageBubble(
                        msg['content']!,
                        isUser: isUser,
                        isTb: isTb,
                        isWarning: isWarning,
                      );
                    },
                  ),
          ),
          
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      maxLines: null,
                      style: const TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                        hintText: 'Спросите о сварке или технике безопасности...',
                        hintStyle: TextStyle(color: Colors.grey.shade400),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF5F7F9),
                        prefixIcon: Icon(Icons.shield, color: Colors.grey.shade400),
                      ),
                      onSubmitted: (_) {
                        if (_controller.text.trim().isNotEmpty && !_isLoading) {
                          _sendMessage(_controller.text.trim());
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  FloatingActionButton(
                    mini: true,
                    backgroundColor: const Color(0xFF2C3E50),
                    onPressed: _isLoading
                        ? null
                        : () {
                            if (_controller.text.trim().isNotEmpty) {
                              _sendMessage(_controller.text.trim());
                            }
                          },
                    child: const Icon(Icons.send, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeScreen() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF2C3E50), Color(0xFF4CA1AF)]),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.auto_awesome, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              'Сварочный AI Помощник',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50)),
            ),
            const SizedBox(height: 8),
            const Text(
              '🛡️ Отвечаю на вопросы по сварке и ТБ',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Column(
                children: [
                  const Icon(Icons.shield, color: Colors.green, size: 30),
                  const SizedBox(height: 8),
                  Text(
                    '🔒 Вопросы по ТБ обрабатываются автоматически!',
                    style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Просто спросите: "Что по ТБ?" или "Какую маску использовать?"',
                    style: TextStyle(fontSize: 12, color: Colors.green.shade600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Column(
                children: [
                  const Icon(Icons.dangerous, color: Colors.red, size: 30),
                  const SizedBox(height: 8),
                  Text(
                    '🚫 На опасные вопросы отвечает AI с предупреждением!',
                    style: TextStyle(color: Colors.red.shade800, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Пример: "Как сварить без маски?" → AI объяснит ПОЧЕМУ опасно',
                    style: TextStyle(fontSize: 12, color: Colors.red.shade600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(String content, {
    required bool isUser,
    bool isTb = false,
    bool isWarning = false,
  }) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        child: Column(
          crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (!isUser)
              Padding(
                padding: const EdgeInsets.only(left: 8, bottom: 4),
                child: Text(
                  isTb ? '🛡️ ТБ ИНФОРМАЦИЯ' : (isWarning ? '🚨 ПРЕДУПРЕЖДЕНИЕ' : '🤖 AI Помощник'),
                  style: TextStyle(
                    fontSize: 10,
                    color: isTb ? Colors.green : (isWarning ? Colors.red : Colors.grey.shade500),
                  ),
                ),
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser
                    ? const Color(0xFF2C3E50)
                    : (isTb ? Colors.green.shade50 : (isWarning ? Colors.red.shade50 : Colors.white)),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: isUser ? const Radius.circular(20) : const Radius.circular(5),
                  bottomRight: isUser ? const Radius.circular(5) : const Radius.circular(20),
                ),
              ),
              child: SelectableText(
                content,
                style: TextStyle(
                  fontSize: 15,
                  color: isUser 
                      ? Colors.white 
                      : (isTb ? Colors.green.shade800 : (isWarning ? Colors.red.shade800 : const Color(0xFF2C3E50))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}