import 'package:flutter/material.dart';

// Модель данных для дефекта
class Defect {
  final String title;
  final String type; // MMA, MIG, TIG, или Все
  final String cause;
  final String solution;

  const Defect({
    required this.title,
    required this.type,
    required this.cause,
    required this.solution,
  });
}

// Временная база данных дефектов (можешь дополнить своими)
final List<Defect> weldingDefects = [
  // --- ММА (Ручная дуговая сварка) ---
  const Defect(
    title: "Залипание электрода",
    type: "MMA",
    cause: "Слишком низкий сварочный ток, сырое покрытие электрода, неверная (слишком короткая) длина дуги.",
    solution: "Добавить сварочный ток, прокалить электроды перед работой, использовать аппарат с функцией Arc Force.",
  ),
  const Defect(
    title: "Шлаковые включения",
    type: "MMA",
    cause: "Плохая зачистка предыдущего валика, неверный угол наклона электрода (шлак забегает вперед ванны), слишком низкий ток.",
    solution: "Тщательно отбивать шлак щеткой, держать правильный угол наклона электрода, чтобы дуга отгоняла шлак назад.",
  ),
  const Defect(
    title: "Нестабильное горение дуги",
    type: "MMA",
    cause: "Плохой контакт «массы» с деталью, сильный магнитный дутьевой эффект, некачественные или отсыревшие электроды.",
    solution: "Зачистить место крепления зажима заземления, изменить угол наклона электрода для борьбы с магнитным дутьем, просушить электроды.",
  ),
  const Defect(
    title: "Козыряние электрода",
    type: "MMA",
    cause: "Неравномерное плавление обмазки электрода из-за её эксцентричности (брак производства) или сильного магнитного дутья.",
    solution: "Заменить партию электродов, периодически поворачивать электрод вокруг своей оси во время сварки, уменьшить длину дуги.",
  ),

  // --- MIG/MAG (Полуавтомат) ---
  const Defect(
    title: "Пористость шва",
    type: "MIG/MAG",
    cause: "Недостаточная защита газом (низкий расход), сквозняк в помещении, ржавчина, масло или краска на металле, забитое сопло горелки.",
    solution: "Увеличить расход газа, закрыть зону сварки от ветра, зачистить металл до блеска УШМ, регулярно чистить сопло от брызг и использовать антипригарный спрей.",
  ),
  const Defect(
    title: "Чрезмерное разбрызгивание металла",
    type: "MIG/MAG",
    cause: "Неправильное соотношение напряжения дуги и скорости подачи проволоки, плохой защитный газ (или его избыток), грязная проволока.",
    solution: "Точно настроить синергетику (напряжение/подача), проверить состав газовой смеси (лучше Ar+CO2 вместо чистого CO2), изменить индуктивность в настройках.",
  ),
  const Defect(
    title: "«Плевание» горелки и утыкание проволоки",
    type: "MIG/MAG",
    cause: "Слишком высокая скорость подачи проволоки при низком напряжении, износ токосъемного наконечника, забился спиральный канал в шланге.",
    solution: "Прибавить напряжение или убавить подачу, заменить токосъемный наконечник под диаметр проволоки, продуть или заменить направляющий канал.",
  ),
  const Defect(
    title: "Несплавление валиков (холодный стык)",
    type: "MIG/MAG",
    cause: "Сварка методом «вперед углом» на слишком высокой скорости, из-за чего жидкий металл натекает на холодную деталь, не успевая её расплавить.",
    solution: "Перейти на метод сварки «назад углом», увеличить сварочный ток, следить, чтобы дуга всегда находилась на переднем крае сварочной ванны.",
  ),

  // --- TIG (Аргонодуговая сварка) ---
  const Defect(
    title: "Вольфрамовые включения",
    type: "TIG",
    cause: "Случайное касание вольфрамовым электродом сварочной ванны или присадочного прутка, слишком высокий ток для данного диаметра вольфрама.",
    solution: "Не касаться электродом ванны, использовать бесконтактный поджиг (HF), правильно подбирать диаметр и заточку вольфрама.",
  ),
  const Defect(
    title: "Окисление сварочной ванны (черный шов)",
    type: "TIG",
    cause: "Рано выключился аргон после гашения дуги, сквозняк сдувает аргон, грязный присадочный пруток.",
    solution: "Увеличить время продувки газа после сварки (Post-Flow) до 5–8 секунд, тщательно протирать присадку обезжиривателем.",
  ),
  const Defect(
    title: "Блуждание дуги",
    type: "TIG",
    cause: "Неправильная или затупившаяся заточка вольфрамового электрода, загрязнение кончика электрода металлом.",
    solution: "Заточить вольфрам вдоль оси (а не поперек) на острый конус, при загрязнении — сразу перетачивать кончик.",
  ),
  const Defect(
    title: "Выгорание легирующих элементов (кипение ванны)",
    type: "TIG",
    cause: "Слишком длинная дуга, перегрев нержавеющей стали из-за слишком медленной скорости ведения горелки.",
    solution: "Держать дугу максимально короткой (1-2 мм), увеличить скорость сварки, использовать импульсный режим (Pulse TIG).",
  ),

  // --- ВСЕ ТИПЫ СВАРКИ (Общие дефекты) ---
  const Defect(
    title: "Подрез шва",
    type: "Все",
    cause: "Слишком высокий сварочный ток, высокая скорость перемещения дуги, неверный угол наклона горелки/электрода (задерживание на стенках).",
    solution: "Уменьшить ток, снизить скорость ведения шва, делать небольшие задержки дуги по краям при совершении колебательных движений.",
  ),
  const Defect(
    title: "Прожог металла",
    type: "Все",
    cause: "Избыточный сварочный ток, слишком маленькая скорость сварки, чрезмерно большой зазор при сборке деталей под сварку.",
    solution: "Снизить сварочный ток, вести горелку быстрее, строго соблюдать технологический зазор при разделке кромок.",
  ),
  const Defect(
    title: "Непровар корня шва",
    type: "Все",
    cause: "Маленький сварочный ток, слишком высокая скорость сварки, малый угол разделки кромок или отсутствие зазора между деталями.",
    solution: "Увеличить ток, уменьшить скорость, делать правильную разделку кромок (60 градусов) и оставлять зазор 1–2 мм.",
  ),
  const Defect(
    title: "Горячие трещины",
    type: "Все",
    cause: "Высокое жесткое закрепление деталей (внутреннее напряжение), неправильный подбор присадочного материала, быстрое охлаждение шва.",
    solution: "Использовать предварительный подогрев массивных деталей, подбирать присадку строго под марку стали, обеспечивать медленное остывание шва.",
  ),
  const Defect(
    title: "Кратер шва (усадочная раковина)",
    type: "Все",
    cause: "Резкий обрыв дуги в конце сварочного прохода без заполнения ванны.",
    solution: "В конце шва делать круговое движение для заполнения кратера, на полуавтомате и TIG использовать функцию заварки кратера (Crater Fill / Спад тока).",
  ),
  const Defect(
    title: "Наплыв металла (натек)",
    type: "Все",
    cause: "Слишком низкое напряжение дуги (или малый ток) при высокой скорости подачи проволоки/электрода. Металл натекает на холодную поверхность основы без сплавления.",
    solution: "Повысить ток/напряжение, уменьшить скорость подачи присадки, тщательно зачищать кромки от окалины.",
  ),
  const Defect(
    title: "Грубая чешуйчатость шва",
    type: "Все",
    cause: "Неравномерное перемещение горелки/электрода, неправильная частота колебательных движений, нестабильная скорость сварки.",
    solution: "Выдерживать постоянную скорость ведения шва, тренировать плавность движений рук, использовать автоматические каретки при возможности.",
  ),
  const Defect(
    title: "Смещение кромок",
    type: "Все",
    cause: "Плохая предварительная сборка деталей, отсутствие или недостаточное количество прихваток перед сваркой, термическая деформация.",
    solution: "Использовать струбцины и сборочные приспособления, ставить более частые и прочные сварочные прихватки перед основным проходом.",
  ),
];

class DefectsScreen extends StatefulWidget {
  const DefectsScreen({super.key});

  @override
  State<DefectsScreen> createState() => _DefectsScreenState();
}

class _DefectsScreenState extends State<DefectsScreen> {
  // Текущий выбранный фильтр (по умолчанию "Все")
  String _selectedType = "Все";

  @override
  Widget build(BuildContext context) {
    // Фильтруем список дефектов на лету в зависимости от выбранного чипа
    final filteredDefects = weldingDefects.where((defect) {
      if (_selectedType == "Все") return true;
      return defect.type == _selectedType || defect.type == "Все";
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Справочник дефектов"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2C3E50),
        elevation: 0,
      ),
      body: Column(
        children: [
          // БЛОК КНОПОК-ФИЛЬТРОВ (Chips)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ["Все", "MMA", "MIG/MAG", "TIG"].map((type) {
                final isSelected = _selectedType == type;
                return ChoiceChip(
                  label: Text(type),
                  selected: isSelected,
                  selectedColor: const Color(0xFF2C3E50),
                  backgroundColor: Colors.grey.shade100,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF2C3E50),
                    fontWeight: FontWeight.bold,
                  ),
                  onSelected: (bool selected) {
                    if (selected) {
                      setState(() {
                        _selectedType = type; // Переключаем фильтр и обновляем экран
                      });
                    }
                  },
                );
              }).toList(),
            ),
          ),

          // СПИСОК ОТФИЛЬТРОВАННЫХ ДЕФЕКТОВ
          Expanded(
            child: filteredDefects.isEmpty
                ? const Center(child: Text("Дефекты для этого типа не найдены"))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredDefects.length,
                    itemBuilder: (context, index) {
                      final defect = filteredDefects[index];
                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.grey.shade200),
                        ),
                        child: ExpansionTile(
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            side: BorderSide(color: Colors.transparent),
                          ),
                          collapsedShape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            side: BorderSide(color: Colors.transparent),
                          ),
                          title: Text(
                            defect.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C3E50),
                              fontSize: 16,
                            ),
                          ),
                          leading: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _getBadgeColor(defect.type),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              defect.type,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Причина:",
                                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(defect.cause, style: const TextStyle(fontSize: 14, height: 1.4)),
                                  const Divider(height: 24),
                                  const Text(
                                    "Решение проблемы:",
                                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(defect.solution, style: const TextStyle(fontSize: 14, height: 1.4)),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Вспомогательный метод для покраски плашек типов сварки
  Color _getBadgeColor(String type) {
    switch (type) {
      case "MMA":
        return Colors.orange;
      case "MIG/MAG":
        return Colors.blue;
      case "TIG":
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}