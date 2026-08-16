import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:cowguard_app/main.dart';
import 'package:cowguard_app/utils/constants.dart';
import 'package:cowguard_app/utils/geo_utils.dart';

void main() {
  group('GeoUtils Unit Tests', () {
    test('Ray casting correctly identifies points inside and outside boundary', () {
      const boundary = AppConstants.initialBoundary;

      // Inside point near center of boundary
      const insidePoint = LatLng(6.8530, 79.9035);
      expect(GeoUtils.isInsideBoundary(insidePoint, boundary), isTrue);

      // Outside point far away
      const outsidePoint = LatLng(6.9271, 79.8612);
      expect(GeoUtils.isInsideBoundary(outsidePoint, boundary), isFalse);
    });

    test('Shoelace area calculation returns positive area in m² and acres', () {
      const boundary = AppConstants.initialBoundary;
      final double areaM2 = GeoUtils.polygonAreaM2(boundary);
      final double acres = GeoUtils.polygonAreaAcres(areaM2);

      expect(areaM2, greaterThan(1000));
      expect(acres, greaterThan(0.1));
    });
  });

  testWidgets('CowGuardApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CowGuardApp());
    expect(find.byType(CowGuardApp), findsOneWidget);
  });
}
