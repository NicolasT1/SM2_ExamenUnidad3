import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_moviles2_grupo03/models/componente_evaluacion.dart';
import 'package:proyecto_moviles2_grupo03/services/calculadora_promedio.dart';
import 'package:proyecto_moviles2_grupo03/utils/validators.dart';

void main() {
  group('Validators (login y registro)', () {
    test('email rechaza vacio y formato invalido, acepta uno valido', () {
      expect(Validators.email(''), 'El correo es requerido');
      expect(Validators.email('   '), 'El correo es requerido');
      expect(Validators.email('nicolas@upt'), isNotNull);
      expect(Validators.email('nicolas.telleria@upt.pe'), isNull);
    });

    test('passwordRegistro exige minimo 8 caracteres', () {
      expect(Validators.passwordRegistro(''), 'La contraseña es requerida');
      expect(
        Validators.passwordRegistro('1234567'),
        'Usa al menos 8 caracteres',
      );
      expect(Validators.passwordRegistro('12345678'), isNull);
    });
  });

  group('CalculadoraPromedio', () {
    test('calcula el promedio ponderado cuando los pesos suman 100', () {
      const componentes = [
        ComponenteEvaluacion(id: '1', nombre: 'Parcial', nota: 12, peso: 40),
        ComponenteEvaluacion(id: '2', nombre: 'Final', nota: 16, peso: 60),
      ];

      // 12 * 0.40 + 16 * 0.60 = 4.8 + 9.6 = 14.4
      expect(
        CalculadoraPromedio.calcularPromedio(componentes),
        closeTo(14.4, 1e-9),
      );
    });

    test('devuelve null si los pesos no suman 100 o la nota sale de 0-20', () {
      const pesosIncompletos = [
        ComponenteEvaluacion(id: '1', nombre: 'Parcial', nota: 12, peso: 30),
        ComponenteEvaluacion(id: '2', nombre: 'Final', nota: 16, peso: 30),
      ];
      const notaFueraDeRango = [
        ComponenteEvaluacion(id: '1', nombre: 'Parcial', nota: 21, peso: 50),
        ComponenteEvaluacion(id: '2', nombre: 'Final', nota: 15, peso: 50),
      ];

      expect(CalculadoraPromedio.calcularPromedio(pesosIncompletos), isNull);
      expect(CalculadoraPromedio.calcularPromedio(notaFueraDeRango), isNull);
    });

    test('aprueba desde 10.5 y desaprueba por debajo', () {
      expect(CalculadoraPromedio.esAprobado(10.5), isTrue);
      expect(CalculadoraPromedio.esAprobado(10.49), isFalse);
    });
  });
}
