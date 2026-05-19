import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Убедитесь, что название пакета совпадает с тем, что в pubspec.yaml
import 'package:flutter_application_1/main.dart'; 

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // ВАЖНО: Если вы переименовали MyApp в main.dart (например, в ChatApp), 
    // измените название и здесь:
    await tester.pumpWidget(const WeldingApp());

    // Проверяем, что счетчик начинается с 0.
    // Исправлено: findsOneWidget (с заглавными O и W)
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Проверяем, что счетчик увеличился.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}