import 'package:flutter/material.dart';

class WeldingCalculatorScreen extends StatefulWidget {
  const WeldingCalculatorScreen({super.key});

  @override
  State<WeldingCalculatorScreen> createState() => _WeldingCalculatorScreenState();
}

class _WeldingCalculatorScreenState extends State<WeldingCalculatorScreen> {
  double thickness = 3.0;
  String metalType = 'Углеродистая сталь';
  String jointType = 'Стыковое';
  String position = 'Нижнее';

  // Результаты
  int minAmps = 90;
  int maxAmps = 120;
  String electrode = 'МР-3 / АНО-21';
  String polarity = 'Переменный/Постоянный (DC-)';

  void _calculate() {
    setState(() {
      // Базовый расчет диаметра электрода
      double d = 3.0;
      if (thickness <= 2) {
        d = 2.0;
      } else if (thickness <= 4) d = 3.0;
      else d = 4.0;

      // Логика подбора тока и марки в зависимости от металла
      if (metalType == 'Углеродистая сталь') {
        minAmps = (d * 30).toInt();
        maxAmps = (d * 40).toInt();
        electrode = (thickness > 3) ? 'УОНИ 13/55' : 'МР-3 / АНО-24';
        polarity = 'Постоянный (DC-)';
      } else if (metalType == 'Нержавеющая сталь') {
        minAmps = (d * 25).toInt(); // Нержавейка варится на меньших токах
        maxAmps = (d * 35).toInt();
        electrode = 'ЦЛ-11 / ОЗЛ-8';
        polarity = 'Постоянный обратный (DC+)';
      } else if (metalType == 'Алюминий (TIG/Спец)') {
        minAmps = (d * 40).toInt();
        maxAmps = (d * 60).toInt();
        electrode = 'ОК 96.20 (или пруток ER4043)';
        polarity = 'Переменный ток (AC)';
      }

      // Корректировка на положение
      if (position == 'Вертикальное') {
        minAmps = (minAmps * 0.85).toInt();
        maxAmps = (maxAmps * 0.85).toInt();
      } else if (position == 'Потолочное') {
        minAmps = (minAmps * 0.8).toInt();
        maxAmps = (maxAmps * 0.8).toInt();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("РАСШИРЕННЫЙ РАСЧЕТ")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildCard("МАТЕРИАЛ И ТОЛЩИНА", Column(
              children: [
                _buildDropdown("Тип металла", metalType, ['Углеродистая сталь', 'Нержавеющая сталь', 'Алюминий (TIG/Спец)'], (v) {
                  metalType = v!; _calculate();
                }),
                Text("Толщина: ${thickness.toStringAsFixed(1)} мм"),
                Slider(value: thickness, min: 1, max: 10, divisions: 18, onChanged: (v) {
                  setState(() => thickness = v); _calculate();
                }),
              ],
            )),
            const SizedBox(height: 12),
            _buildCard("ПАРАМЕТРЫ ШВА", Row(
              children: [
                Expanded(child: _buildDropdown("Тип", jointType, ['Стыковое', 'Тавровое', 'Угловое'], (v) { jointType = v!; _calculate(); })),
                const SizedBox(width: 10),
                Expanded(child: _buildDropdown("Положение", position, ['Нижнее', 'Вертикальное', 'Потолочное'], (v) { position = v!; _calculate(); })),
              ],
            )),
            const SizedBox(height: 20),
            _resultBox("Рекомендуемый ток", "$minAmps - $maxAmps Ампер", Icons.bolt, Colors.orange),
            _resultBox("Марка электрода", electrode, Icons.build, Colors.blue),
            _resultBox("Полярность", polarity, Icons.swap_vert, Colors.purple),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, Widget child) {
    return Card(
      child: Padding(padding: const EdgeInsets.all(16), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)), const SizedBox(height: 10), child],
      )),
    );
  }

  Widget _buildDropdown(String label, String value, List<String> items, ValueChanged<String?> onChanged) {
    return DropdownButton<String>(
      value: value, isExpanded: true,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
    );
  }

  Widget _resultBox(String label, String val, IconData icon, Color col) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: col.withOpacity(0.3))),
      child: Row(children: [Icon(icon, color: col), const SizedBox(width: 15), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(fontSize: 12)), Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))])]),
    );
  }
}