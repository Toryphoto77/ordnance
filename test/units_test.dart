import 'package:firearms_catalog/src/core/units/units.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('unit conversion', () {
    test('length converts between millimetres and inches', () {
      expect(Units.mmToIn(25.4), closeTo(1, 1e-9));
      expect(Units.lengthFromMm(202, UnitSystem.imperial), '7.95 in');
      expect(Units.lengthFromMm(202, UnitSystem.metric), '202 mm');
      expect(Units.lengthFromMm(114, UnitSystem.imperial), '4.49 in');
    });

    test('weight converts between grams and pounds', () {
      expect(Units.gToLb(453.59237), closeTo(1, 1e-9));
      expect(Units.weightFromG(708, UnitSystem.imperial), '1.56 lb');
      expect(Units.weightFromG(708, UnitSystem.metric), '708 g');
    });

    test('velocity and pressure show the requested system', () {
      expect(Units.velocityFromFps(2700, UnitSystem.imperial), '2700 fps');
      expect(Units.velocityFromFps(2700, UnitSystem.metric), '823 m/s');
      expect(Units.pressureFromPsi(35000, UnitSystem.imperial), '35000 psi');
      expect(Units.pressureFromPsi(35000, UnitSystem.metric), '2413.2 bar');
    });

    test('distance defaults to yards', () {
      expect(Units.distanceFromM(100, UnitSystem.imperial), '109 yd');
      expect(Units.distanceFromM(100, UnitSystem.metric), '100 m');
    });

    test('numbers trim trailing zeros without losing precision', () {
      expect(Units.formatNumber(2), '2');
      expect(Units.formatNumber(2.5), '2.5');
      expect(Units.formatNumber(7.9500, maxDecimals: 2), '7.95');
      expect(Units.formatNumber(0.754, maxDecimals: 3), '0.754');
    });
  });
}
