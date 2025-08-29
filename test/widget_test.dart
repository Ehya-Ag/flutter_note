import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Affichage du texte Bienvenue', (WidgetTester tester) async {
    // Créer un widget de test
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Text('Bienvenue'),
        ),
      ),
    );

    // Vérifier que le texte s’affiche
    expect(find.text('Bienvenue'), findsOneWidget);
  });
}
