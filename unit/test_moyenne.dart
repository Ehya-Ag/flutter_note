import 'package:flutter_test/flutter_test.dart';

double calculerMoyenne(List<double> notes) {
  if (notes.isEmpty) return 0.0;
  double somme = notes.reduce((a, b) => a + b);
  return somme / notes.length;
}

void main() {
  group('Tests unitaires calculerMoyenne', () {
    test('Moyenne de deux notes', () {
      expect(calculerMoyenne([10, 20]), 15);
    });

    test('Moyenne liste vide', () {
      expect(calculerMoyenne([]), 0.0);
    });

    test('Moyenne avec plusieurs notes', () {
      expect(calculerMoyenne([5, 10, 15]), 10);
    });
  });
}
