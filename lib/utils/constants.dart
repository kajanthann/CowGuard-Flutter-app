import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

/// App color palette matching the React dashboard theme
class AppColors {
  // Primary Greens
  static const Color primary = Color(0xFF16A34A);       // Tailwind green-600
  static const Color primaryDark = Color(0xFF15803D);   // Tailwind green-700
  static const Color primaryLight = Color(0xFF22C55E);  // Tailwind green-500
  static const Color primaryTint = Color(0xFFDCFCE7);   // Tailwind green-100
  static const Color primaryBg = Color(0xFFF0FDF4);     // Tailwind green-50
  static const Color primaryBorder = Color(0xFFBBF7D0); // Tailwind green-200

  // Alert & Outside (Red)
  static const Color danger = Color(0xFFDC2626);        // Tailwind red-600
  static const Color dangerLight = Color(0xFFEF4444);   // Tailwind red-500
  static const Color dangerTint = Color(0xFFFEE2E2);    // Tailwind red-100
  static const Color dangerBg = Color(0xFFFEF2F2);      // Tailwind red-50
  static const Color dangerBorder = Color(0xFFFECACA);  // Tailwind red-200

  // Warning & Low Battery (Yellow / Amber)
  static const Color warning = Color(0xFFCA8A04);       // Tailwind yellow-600
  static const Color warningLight = Color(0xFFEAB308);  // Tailwind yellow-500
  static const Color warningTint = Color(0xFFFEF08A);   // Tailwind yellow-200
  static const Color warningBg = Color(0xFFFEFCE8);     // Tailwind yellow-50
  static const Color warningBorder = Color(0xFFFEF08A); // Tailwind yellow-200

  // Neutral & Gray Tones
  static const Color background = Color(0xFFF9FAFB);    // Tailwind gray-50
  static const Color cardBg = Colors.white;
  static const Color border = Color(0xFFE5E7EB);        // Tailwind gray-200
  static const Color borderMedium = Color(0xFFD1D5DB);  // Tailwind gray-300
  static const Color textDark = Color(0xFF1F2937);      // Tailwind gray-800
  static const Color textBody = Color(0xFF374151);      // Tailwind gray-700
  static const Color textMuted = Color(0xFF6B7280);     // Tailwind gray-500
  static const Color textLight = Color(0xFF9CA3AF);     // Tailwind gray-400
}

/// Firebase and API Configuration
class FirebaseConfig {
  static const String databaseUrl =
      'https://cowguard-16b25-default-rtdb.asia-southeast1.firebasedatabase.app';
  static const String cowsEndpoint = '$databaseUrl/cows.json';

  static String cowDetailEndpoint(String cowId) =>
      '$databaseUrl/cows/$cowId.json';
}

/// Constants matching React AppContext
class AppConstants {
  static const String prefsTokenKey = 'auth_token';
  static const String prefsUserEmailKey = 'auth_user_email';

  static const int lowBatteryThreshold = 20;
  static const int offlineTimeoutMs = 180000; // 3 minutes

  /// Exact 17-point Farm Boundary polygon coordinates from React dashboard
  static const List<LatLng> initialBoundary = [
    LatLng(6.853737, 79.905842),
    LatLng(6.852922, 79.905770),
    LatLng(6.851838, 79.905475),
    LatLng(6.851726, 79.904571),
    LatLng(6.851275, 79.904172),
    LatLng(6.851579, 79.902837),
    LatLng(6.851493, 79.901925),
    LatLng(6.852037, 79.901640),
    LatLng(6.851706, 79.900750),
    LatLng(6.851882, 79.899242),
    LatLng(6.852811, 79.899720),
    LatLng(6.852645, 79.901454),
    LatLng(6.852713, 79.903075),
    LatLng(6.855174, 79.903442),
    LatLng(6.855224, 79.903987),
    LatLng(6.855348, 79.904339),
    LatLng(6.855046, 79.906410),
  ];
}