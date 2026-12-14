import 'package:flutter_test/flutter_test.dart';
import 'package:land_measurement/models/units.dart';
import 'package:land_measurement/services/calculation_service.dart';

void main() {
  group('Land Measurement formula tests', () {
    final calc = CalculationService();

    test('Square area is side squared', () {
      final res = calc.calculateSquareArea(20.0);
      expect(res.sqFeet, 400.0);
      expect(res.getValue(LandUnit.squareFeet), 400.0);
    });

    test('Rectangular area and shotok conversion', () {
      final res = calc.calculateRectangularArea(100.0, 50.0);
      expect(res.sqFeet, 5000.0);
      // 1 Shotok = 435.6 sq ft
      expect((res.getValue(LandUnit.shotok) - 11.478).abs() < 0.01, isTrue);
    });

    test("Heron's formula for a 3-4-5 triangle", () {
      final res = calc.calculateTriangleHeron(
        sideAFeet: 3.0,
        sideBFeet: 4.0,
        sideCFeet: 5.0,
      );
      expect(res.sqFeet, 6.0);
    });

    test('Linear conversion keeps feet and inches', () {
      final res = calc.convertLinear(
        primaryValue: 10.0,
        inches: 6.0,
        fromUnit: LinearUnit.foot,
      );
      expect(res.totalFeet, 10.5);
      expect(res.feetPart, 10);
      expect(res.inchPart, 6.0);
    });

    test('Traditional area multipliers are consistent', () {
      expect(LandUnit.katha.toSqFeet(1), 720.0);
      expect(LandUnit.bigha.toSqFeet(1), 14400.0);
      expect(LandUnit.shotok.toSqFeet(1), 435.6);
      expect(LandUnit.kora.toSqFeet(1), closeTo(871.2, 0.001));
      expect(LandUnit.kani.toSqFeet(1), closeTo(69696.0, 0.001));
      expect(LandUnit.acre.toSqFeet(1), 43560.0);
    });
  });

  group('Invalid input rejection', () {
    final calc = CalculationService();

    test("Heron's formula rejects NaN and invalid triangles", () {
      expect(
        () => calc.calculateTriangleHeron(
          sideAFeet: double.nan,
          sideBFeet: 4,
          sideCFeet: 5,
        ),
        throwsArgumentError,
      );
      expect(
        () => calc.calculateTriangleHeron(
          sideAFeet: 1,
          sideBFeet: 2,
          sideCFeet: 9,
        ),
        throwsArgumentError,
      );
    });

    test('Side results never attempt to floor NaN or infinity', () {
      expect(
        () => calc.createSideResult(
          feet: double.nan,
          label: 'radius',
          formula: '',
        ),
        throwsArgumentError,
      );
      expect(
        () => calc.createSideResult(
          feet: double.infinity,
          label: 'radius',
          formula: '',
        ),
        throwsArgumentError,
      );
    });

    test('Circular and quadrilateral side calculations reject bad amounts', () {
      expect(
        () => calc.calculateCircularDimensions(
          landAmount: double.nan,
          landUnit: LandUnit.shotok,
        ),
        throwsArgumentError,
      );
      expect(
        () => calc.calculateQuadrilateralSide(
          landAmount: 100,
          landUnit: LandUnit.shotok,
          firstSideFeet: 0,
        ),
        throwsArgumentError,
      );
    });
  });
}
