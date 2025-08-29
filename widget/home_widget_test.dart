import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Affichage du texte Bienvenue', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Text('Bienvenue'),
        ),
      ),
    );

    expect(find.text('Bienvenue'), findsOneWidget);
  });
}
