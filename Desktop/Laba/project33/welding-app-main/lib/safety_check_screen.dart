import 'package:flutter/material.dart';

class SafetyCheckScreen extends StatefulWidget {
  const SafetyCheckScreen({super.key});

  @override
  State<SafetyCheckScreen> createState() => _SafetyCheckScreenState();
}

class _SafetyCheckScreenState extends State<SafetyCheckScreen> {
  // Список пунктов ТБ
  final List<Map<String, dynamic>> _allSafetyItems = [
    {'text': '🔧 Маска сварщика надета и исправна', 'icon': Icons.face_retouching_natural},
    {'text': '🧤 Краги и перчатки надеты, без повреждений', 'icon': Icons.handshake},
    {'text': '⚡ Заземление проверено и надёжно закреплено', 'icon': Icons.electric_bolt},
    {'text': '💨 Вентиляция включена и работает', 'icon': Icons.air},
    {'text': '🔥 Рядом нет легковоспламеняющихся жидкостей', 'icon': Icons.local_fire_department},
    {'text': '🛡️ Огнетушитель на месте и исправен', 'icon': Icons.fire_extinguisher},
    {'text': '🔌 Сварочные кабели не повреждены', 'icon': Icons.cable},
    {'text': '👕 Спецодежда (брезентовая куртка) надета', 'icon': Icons.checkroom},
    {'text': '🫙 Газовые баллоны закреплены вертикально', 'icon': Icons.science},
    {'text': '💡 Освещение рабочего места достаточное', 'icon': Icons.lightbulb},
  ];

  List<Map<String, dynamic>> _visibleItems = [];
  int _currentStep = 0;
  bool _allCompleted = false;

  @override
  void initState() {
    super.initState();
    _visibleItems = [
      {
        'text': _allSafetyItems[0]['text'],
        'icon': _allSafetyItems[0]['icon'],
        'completed': false,
      }
    ];
    _currentStep = 0;
  }

  void _confirmItem(int index) {
    setState(() {
      _visibleItems[index]['completed'] = true;
      
      if (_currentStep + 1 < _allSafetyItems.length) {
        _currentStep++;
        _visibleItems.add({
          'text': _allSafetyItems[_currentStep]['text'],
          'icon': _allSafetyItems[_currentStep]['icon'],
          'completed': false,
        });
      } else {
        _allCompleted = true;
      }
    });
  }

  void _resetAndGoBack() {
    setState(() {
      _visibleItems = [
        {
          'text': _allSafetyItems[0]['text'],
          'icon': _allSafetyItems[0]['icon'],
          'completed': false,
        }
      ];
      _currentStep = 0;
      _allCompleted = false;
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 40),
            SizedBox(width: 12),
            Text('Безопасность подтверждена', style: TextStyle(fontSize: 20)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.verified, color: Colors.green, size: 80),
            const SizedBox(height: 20),
            const Text(
              '✅ Все пункты техники безопасности выполнены!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Text(
                    'Можно приступать к работе!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Помните: соблюдение ТБ - залог вашего здоровья!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('НАЧАТЬ РАБОТУ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        title: const Text('Контроль безопасности', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white), ),
        backgroundColor: const Color(0xFF1A1A2E),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 28),
          onPressed: () {
            _resetAndGoBack();
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Прогресс-бар
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Прогресс проверки',
                        style: TextStyle(color: Colors.grey.shade400, fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_currentStep + 1}/${_allSafetyItems.length}',
                          style: const TextStyle(color: Colors.orange, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: (_currentStep + 1) / _allSafetyItems.length,
                    backgroundColor: Colors.grey.shade800,
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                    minHeight: 12,
                  ),
                ],
              ),
            ),
            
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.timeline, color: Colors.orange, size: 32),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'ПОДТВЕРДИТЕ КАЖДЫЙ ПУНКТ ПО ПОРЯДКУ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 8),
            
            // СПИСОК ПУНКТОВ ТБ
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _visibleItems.length,
                itemBuilder: (context, index) {
                  final item = _visibleItems[index];
                  final isCompleted = item['completed'] == true;
                  final isCurrent = index == _visibleItems.length - 1 && !isCompleted;
                  
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: isCompleted 
                          ? Colors.green.withOpacity(0.15) 
                          : (isCurrent ? const Color(0xFF16213E) : Colors.grey.withOpacity(0.08)),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isCompleted 
                            ? Colors.green 
                            : (isCurrent ? Colors.orange : Colors.grey.shade800),
                        width: isCurrent ? 3 : 1.5,
                      ),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      leading: Container(
                        width: 50, // Уменьшил с 64
                        height: 50, // Уменьшил с 64
                        decoration: BoxDecoration(
                          color: isCompleted 
                              ? Colors.green.withOpacity(0.3) 
                              : (isCurrent ? Colors.orange.withOpacity(0.3) : Colors.grey.withOpacity(0.2)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          item['icon'],
                          color: isCompleted ? Colors.green : (isCurrent ? Colors.orange : Colors.grey),
                          size: 28, // Уменьшил с 36
                        ),
                      ),
                      title: Text(
                        item['text'],
                        style: TextStyle(
                          fontSize: 13, // УМЕНЬШЕНО С 16
                          fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                          color: isCompleted 
                              ? Colors.green.shade300 
                              : (isCurrent ? Colors.white : Colors.grey.shade400),
                          decoration: isCompleted ? TextDecoration.lineThrough : null,
                          decorationColor: Colors.green,
                          decorationThickness: 2,
                        ),
                      ),
                      trailing: isCompleted
                          ? const Icon(Icons.check_circle, color: Colors.green, size: 28)
                          : ElevatedButton(
                              onPressed: () => _confirmItem(index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              ),
                              child: const Text(
                                'Подтверждаю',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                    ),
                  );
                },
              ),
            ),
            
            // Девиз
            Container(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.orange.shade800, Colors.orange.shade600],
                  ),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Text(
                  'ПРОВЕРЬ ВСЕ!!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 3,
                  ),
                ),
              ),
            ),
            
            if (_allCompleted)
              Container(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _showCompletionDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle, size: 28),
                        SizedBox(width: 12),
                        Text(
                          'ЗАВЕРШИТЬ ПРОВЕРКУ',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}