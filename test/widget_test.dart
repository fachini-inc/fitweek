import 'package:flutter_test/flutter_test.dart';
import 'package:fitweek/utils/exercise_validator.dart';

void main() {
  group('Validacao do nome do exercicio', () {
    test('Rejeitar nome vazio', () {
      expect(ExerciseValidator.isValidName(''), isFalse);
    });

    test('Rejeitar nome contendo apenas espacos', () {
      expect(ExerciseValidator.isValidName('   '), isFalse);
    });

    test('Aceitar nome valido', () {
      expect(ExerciseValidator.isValidName('Supino'), isTrue);
    });

    test('Aceitar nome valido com espacos externos', () {
      expect(ExerciseValidator.isValidName(' Supino '), isTrue);
    });
  });
}