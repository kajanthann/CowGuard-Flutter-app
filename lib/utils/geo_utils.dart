import 'dart:math' as math;
import 'package:latlong2/latlong.dart';

class GeoUtils {
  /// Ray-casting algorithm to test if a LatLng coordinate is inside a polygon boundary
  static bool isInsideBoundary(LatLng point, List<LatLng> polygon) {
    if (polygon.length < 3) return false;
    if (!point.latitude.isFinite || !point.longitude.isFinite) return false;

    bool inside = false;
    int j = polygon.length - 1;

    for (int i = 0; i < polygon.length; i++) {
      final double xi = polygon[i].longitude;
      final double yi = polygon[i].latitude;
      final double xj = polygon[j].longitude;
      final double yj = polygon[j].latitude;

      final bool intersects = ((yi > point.latitude) != (yj > point.latitude)) &&
          (point.longitude <
              (xj - xi) * (point.latitude - yi) / (yj - yi) + xi);

      if (intersects) {
        inside = !inside;
      }
      j = i;
    }
    return inside;
  }

  /// Shoelace formula to calculate approximate spherical polygon area in square meters
  static double polygonAreaM2(List<LatLng> boundary) {
    if (boundary.length < 3) return 0.0;
    const double r = 6378137.0; // Earth radius in meters

    double toRad(double deg) => deg * math.pi / 180.0;

    double area = 0.0;
    final int n = boundary.length;
    for (int i = 0; i < n; i++) {
      final p1 = boundary[i];
      final p2 = boundary[(i + 1) % n];
      area += toRad(p2.longitude - p1.longitude) *
          (2.0 + math.sin(toRad(p1.latitude)) + math.sin(toRad(p2.latitude)));
    }
    return (area.abs() * r * r) / 2.0;
  }

  /// Convert square meters to acres
  static double polygonAreaAcres(double areaM2) {
    return areaM2 / 4046.8564224;
  }

  /// Formats relative time elapsed since a timestamp
  static String formatRelativeTime(int? receivedAt, String? fallbackDate, String? fallbackTime) {
    if (receivedAt == null || receivedAt == 0) {
      if (fallbackDate != null && fallbackDate != '-' && fallbackTime != null && fallbackTime != '-') {
        return '$fallbackDate $fallbackTime';
      }
      return 'No Data';
    }

    final int now = DateTime.now().millisecondsSinceEpoch;
    final int diff = now - receivedAt;
    final int safeDiff = math.max(0, diff);

    final int seconds = (safeDiff / 1000).floor();
    final int minutes = (safeDiff / 60000).floor();

    if (seconds < 60) {
      return seconds <= 5 ? 'Just now' : '$seconds sec ago';
    } else if (minutes < 60) {
      return '$minutes min ago';
    } else if (minutes < 1440) {
      final int hours = (minutes / 60).floor();
      return '$hours hour${hours > 1 ? 's' : ''} ago';
    } else {
      final int days = (minutes / 1440).floor();
      return '$days day${days > 1 ? 's' : ''} ago';
    }
  }

  /// Check online status (online if received within threshold)
  static bool isOnline(int? receivedAt, {int thresholdMs = 180000}) {
    if (receivedAt == null || receivedAt == 0) return false;
    final int now = DateTime.now().millisecondsSinceEpoch;
    return (now - receivedAt) <= thresholdMs;
  }
}
