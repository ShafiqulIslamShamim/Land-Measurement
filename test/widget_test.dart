import 'package:flutter_test/flutter_test.dart';
import 'package:land_measurement_app/main.dart';
import 'package:land_measurement_app/models/units.dart';
import 'package:land_measurement_app/services/calculation_service.dart';

void main() {
  group('Land Measurement Formula Tests', () {
    final calc = CalculationService();

    test('Square Area calculation test', () {
      final res = calc.calculateSquareArea(20.0);
      expect(res.sqFeet, 400.0);
      expect(res.getValue(LandUnit.squareFeet), 400.0);
    });

    test('Rectangular Area calculation test', () {
      final res = calc.calculateRectangularArea(100.0, 50.0);
      expect(res.sqFeet, 5000.0);
      // 5000 sq ft in Shotok (1 Shotok = 435.6 sq ft)
      expect((res.getValue(LandUnit.shotok) - 11.478).abs() < 0.01, true);
    });

    test('Triangle Heron formula test', () {
      // 3-4-5 right triangle -> Area = 6
      final res = calc.calculateTriangleHeron(
        sideAFeet: 3.0,
        sideBFeet: 4.0,
        sideCFeet: 5.0,
      );
      expect(res.sqFeet, 6.0);
    });

    test('Linear Unit Conversions', () {
      final res = calc.convertLinear(
        primaryValue: 10.0,
        inches: 6.0,
        fromUnit: LinearUnit.foot,
      );
      expect(res.totalFeet, 10.5);
      expect(res.feetPart, 10);
      expect(res.inchPart, 6.0);
    });
  });

  testWidgets('App loads home screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const LandMeasurementApp());
    expect(find.text('Land Measurement'), findsOneWidget);
    expect(find.text('AREA CALCULATION'), findsOneWidget);
    expect(find.text('CONVERSION'), findsOneWidget);
    expect(find.text('SIDE CALCULATION'), findsOneWidget);
  });
}
