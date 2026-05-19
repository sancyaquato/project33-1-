import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; 
import 'gosts_data.dart';

// 1. ПОИСКОВАЯ СТРОКА (Контроллер и метод поиска живут строго здесь)
class GostSearchWidget extends StatefulWidget {
  const GostSearchWidget({super.key});

  @override
  State<GostSearchWidget> createState() => _GostSearchWidgetState();
}

class _GostSearchWidgetState extends State<GostSearchWidget> {
  final TextEditingController _searchController = TextEditingController();

  // Метод поиска теперь находится внутри своего класса и видит _searchController
  Future<void> _searchGostOnWeb() async {
    final String query = _searchController.text.trim();
    
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введите номер ГОСТа для поиска')),
      );
      return;
    }

    // Очищаем ввод от букв и пробелов, оставляем только цифры и дефис
    String cleanQuery = query
        .toLowerCase()
        .replaceAll('гост', '')
        .replaceAll(' ', '')
        .trim();

    String urlString;

    // 1. Если пользователь САМ ввел год через дефис (например, 5264-80)
    if (cleanQuery.contains('-')) {
      urlString = "https://gostexpert.ru/gost/gost-$cleanQuery";
    } 
    // 2. Если ввел БЕЗ ГОДА, проверяем по нашей базе популярных сварочных ГОСТов
    else {
      // Карта автоматического подбора года для сварочных ГОСТов
      final Map<String, String> weldingYears = {
        "5264": "80",   // Ручная дуговая сварка
        "14771": "76",  // Дуговая сварка в защитном газе
        "11534": "75",  // Автоматическая и полуавтоматическая сварка под флюсом
        "16037": "80",  // Сварка стальных трубопроводов
        "23518": "79",  // Дуговая сварка под углом
        "8713": "79",   // Сварка под флюсом
        "15878": "79",  // Контактная сварка
      };

      if (weldingYears.containsKey(cleanQuery)) {
        // Если нашли в базе, подставляем год (получится, например, gost-5264-80)
        String autoYear = weldingYears[cleanQuery]!;
        urlString = "https://gostexpert.ru/gost/gost-$cleanQuery-$autoYear";
      } else {
        // 3. Если это какой-то другой ГОСТ без года, отправляем в поиск Яндекса,
        // чтобы пользователь не поймал ошибку 404, а гарантированно нашел документ
        final String fullQuery = "site:gostexpert.ru ГОСТ $cleanQuery";
        final String encodedQuery = Uri.encodeComponent(fullQuery);
        urlString = "https://yandex.ru/search/?text=$encodedQuery";
      }
    }

    final Uri url = Uri.parse(urlString);

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Не удалось открыть страницу ГОСТа")),
        );
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFF2C3E50)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Color(0xFF2C3E50)),
              decoration: const InputDecoration(
                hintText: 'Введите ГОСТ (например, 5264-80)',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                border: InputBorder.none,
              ),
              onSubmitted: (_) => _searchGostOnWeb(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward, color: Colors.blue),
            onPressed: _searchGostOnWeb,
          ),
        ],
      ),
    );
  }
}

// 2. ОСНОВНОЙ ЭКРАН СПРАВОЧНИКА
class GostListScreen extends StatelessWidget {
  const GostListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Справочник ГОСТ"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2C3E50),
        elevation: 0,
      ),
      body: Column(
        children: [
          const GostSearchWidget(), // Подключаем виджет строки поиска
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: weldingGosts.length,
              itemBuilder: (context, index) {
                final gost = weldingGosts[index];
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(
                      gost.id, 
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2C3E50))
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(gost.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                    onTap: () => _showGostDetails(context, gost),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showGostDetails(BuildContext context, Gost gost) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24.0),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                gost.id, 
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50))
              ),
              const SizedBox(height: 8),
              Text(
                gost.title, 
                style: const TextStyle(fontSize: 18, color: Colors.blueGrey, fontWeight: FontWeight.w500)
              ),
              const Divider(height: 30),
              Text(
                gost.description, 
                style: const TextStyle(fontSize: 16, height: 1.5)
              ),
              const SizedBox(height: 30),
              
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 54),
                  side: const BorderSide(color: Colors.blue, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.language),
                label: const Text("Читать полный текст в Edge", style: TextStyle(fontSize: 16)),
                onPressed: () async {
                  final Uri url = Uri.parse(gost.url);
                  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Не удалось открыть ссылку")),
                      );
                    }
                  }
                },
              ),
              
              const SizedBox(height: 12),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2C3E50),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context), 
                child: const Text("Понятно", style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}