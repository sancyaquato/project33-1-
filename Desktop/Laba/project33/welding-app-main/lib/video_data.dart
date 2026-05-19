class WeldingVideo {
  final String title;
  final String url;
  final List<String> keyPoints;

  WeldingVideo({
    required this.title,
    required this.url,
    required this.keyPoints,
  });
}

List<WeldingVideo> weldingTutorials = [
  WeldingVideo(
    title: "1) Виды сварки",
    url: "https://www.youtube.com/watch?v=nhpeFEUZcfk&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=1&pp=iAQB",
    keyPoints: [
      "MMA (РДС): Ручная дуговая сварка штучным электродом. Простая, мобильная, варит на улице при ветре.",
      "MIG/MAG: Полуавтомат. Проволока подается сама, высокая скорость работы, аккуратные швы на тонком металле.",
      "TIG: Аргон. Сварка вольфрамовым электродом, дает ювелирные и прочные швы без брызг.",
    ],
  ),
  WeldingVideo(
    title: "2) Электроды и их покрытие",
    url: "https://www.youtube.com/watch?v=RB1fRkUgknc&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=2&pp=iAQB",
    keyPoints: [
      "Рутиловые (МР-3): Идеальны для новичков, легко поджигаются повторно, варят по ржавчине.",
      "Основные (УОНИ-13/55): Ответственные конструкции, высокая прочность шва, требуют сухого металла.",
      "Диаметр: Подбирается под толщину металла (например, для металла 3 мм нужен электрод 3 мм).",
    ],
  ),
  WeldingVideo(
    title: "3) Первый поджиг",
    url: "https://www.youtube.com/watch?v=d-xmxql4Jy8&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=3&pp=iAQB",
    keyPoints: [
      "Способы поджига: 'Чирканье' (как спичкой по коробку) или 'Постукивание' (вертикальный удар по металлу).",
      "Длина дуги: Должна быть стабильной и равняться диаметру самого стержня электрода (2-3 мм).",
      "Угол: Держите электрод под наклоном 15-30 градусов углом назад или углом вперед.",
    ],
  ),
  WeldingVideo(
    title: "4) Сварка Миг и Маг",
    url: "https://www.youtube.com/watch?v=0diirkRqnVU&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=4&pp=iAQB",
    keyPoints: [
      "MIG: Сварка в среде инертного газа (чистый Аргон) для алюминия, меди и титана.",
      "MAG: Сварка в активном газе (углекислота CO2 или смесь с аргоном) для черных сталей.",
      "Вылет проволоки: Оптимальное расстояние от сопла горелки до детали составляет 8-12 мм.",
    ],
  ),
  WeldingVideo(
    title: "5) Сварка Тиг Миг ММА крупным планом",
    url: "https://www.youtube.com/watch?v=e_rS_b6gvJs&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=5&pp=iAQB",
    keyPoints: [
      "Сварочная ванна: В ММА важно видеть границу жидкого металла и не путать его с жидким шлаком.",
      "Перенос металла: В MIG/MAG наглядно виден процесс оплавления проволоки и струйный перенос.",
      "Ванна TIG: Чистый процесс формирования шва без брызг за счет горения дуги на вольфраме.",
    ],
  ),
  WeldingVideo(
    title: "6) ММА и полуавтомат настройка",
    url: "https://www.youtube.com/watch?v=4SzenbIHr7I&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=6&pp=iAQB",
    keyPoints: [
      "Ток ММА: Базовый расчет — 30-40 Ампер на 1 миллиметр диаметра электрода.",
      "Полярность MMA: Прямая (минус на держателе) — горит холоднее; Обратная (плюс на держателе) — глубже провар.",
      "Синхронность MIG: Настройка скорости подачи проволоки автоматически меняет силу сварочного тока.",
    ],
  ),
  WeldingVideo(
    title: "7) Настройка миг нержавейки",
    url: "https://www.youtube.com/watch?v=3IYQzDDz9YM&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=7&pp=iAQB",
    keyPoints: [
      "Защитный газ: Используется смесь Аргон + Углекислота (обычно 98% Аргона и 2% CO2) для стабильной дуги.",
      "Проволока: Обязательно применяется специальная нержавеющая проволока (например, ER308L).",
      "Режим пульса: Рекомендуется варить в импульсном режиме (Pulse) во избежание перегрева нержавеющей стали.",
    ],
  ),
  WeldingVideo(
    title: "8) Настройка тиг под алюминий",
    url: "https://www.youtube.com/watch?v=N406f1Mr7p4&list=PLxp1zUitPmv3VR5IN4LQg_zgS-kzGSKhi&index=8&pp=iAQB",
    keyPoints: [
      "Род тока: Алюминий варят исключительно на переменном токе (AC) для разрушения оксидной пленки.",
      "Баланс полярности: Регулирует очистку шва от оксида (плюс) и глубину провара металла (минус).",
      "Форма вольфрама: Для работы на переменном токе (AC) кончик вольпля затачивается в форме полусферы (шарика).",
    ],
  ),
];

