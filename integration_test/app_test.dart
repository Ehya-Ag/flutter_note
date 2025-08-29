import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:note/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Affichage liste, détails et calcul moyenne', (tester) async {
    // Lancer l'application
    app.main();
    await tester.pumpAndSettle();

    // 1️⃣ Vérifie que la liste des étudiants est affichée
    expect(find.text('Liste des étudiants et de leurs moyennes :'), findsOneWidget);
    expect(find.text('Nom: Alice'), findsOneWidget);
    expect(find.text('Nom: Bob'), findsOneWidget);

    // 2️⃣ Vérifie les détails du premier étudiant
    final premierEtudiant = find.text('Nom: Alice');
    await tester.ensureVisible(premierEtudiant);
    await tester.tap(premierEtudiant);
    await tester.pumpAndSettle();

    // Vérifie la page détail
    expect(find.text('Nom de l\'étudiant : Alice'), findsOneWidget);
    expect(find.text('Moyenne : 17.25'), findsOneWidget);

    // Retourne à la page principale
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 3️⃣ Clique sur le bouton "Calculer la moyenne de la classe"
    final boutonMoyenne = find.text('Calculer la moyenne de la classe');
    expect(boutonMoyenne, findsOneWidget);
    await tester.tap(boutonMoyenne);
    await tester.pumpAndSettle();

    // Vérifie que la moyenne est affichée
    expect(find.textContaining('La moyenne des étudiants est :'), findsOneWidget);
  });
}
