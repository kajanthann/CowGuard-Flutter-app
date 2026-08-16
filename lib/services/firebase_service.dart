import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import '../models/cow.dart';
import '../utils/constants.dart';

class FirebaseService {
  final http.Client _client = http.Client();

  /// Default demo dummy cows matching React AppContext.jsx
  static List<Cow> getDummyCows({List<LatLng>? boundary}) {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final activeBoundary = boundary ?? AppConstants.initialBoundary;

    final dummyList = [
      {
        'cowId': 'COW02',
        'name': 'Mala',
        'breed': 'Jersey',
        'deviceId': 'COW02',
        'latitude': 6.8525,
        'longitude': 79.9035,
        'altitude': 20.4,
        'speed': 0.4,
        'satellites': 8,
        'hdop': 0.9,
        'rssi': -35,
        'snr': 10,
        'packetID': 500,
        'battery': 85,
        'date': 'Demo Data',
        'time': 'Live Demo',
        'receivedAt': now,
        'isDummy': true,
      },
      {
        'cowId': 'COW03',
        'name': 'Nila',
        'breed': 'Holstein',
        'deviceId': 'COW03',
        'latitude': 6.853,
        'longitude': 79.9048,
        'altitude': 21.1,
        'speed': 0.2,
        'satellites': 7,
        'hdop': 1.1,
        'rssi': -40,
        'snr': 9,
        'packetID': 600,
        'battery': 65,
        'date': 'Demo Data',
        'time': 'Live Demo',
        'receivedAt': now - 60000,
        'isDummy': true,
      },
      {
        'cowId': 'COW04',
        'name': 'Ganga',
        'breed': 'Brown Swiss',
        'deviceId': 'COW04',
        'latitude': 6.854,
        'longitude': 79.9039,
        'altitude': 19.8,
        'speed': 0.0,
        'satellites': 6,
        'hdop': 1.2,
        'rssi': -45,
        'snr': 8,
        'packetID': 700,
        'battery': 45,
        'date': 'Demo Data',
        'time': 'Live Demo',
        'receivedAt': now - 180000,
        'isDummy': true,
      },
      {
        'cowId': 'COW05',
        'name': 'Kamala',
        'breed': 'Sahiwal',
        'deviceId': 'COW05',
        'latitude': 6.8565,
        'longitude': 79.9085,
        'altitude': 23.2,
        'speed': 1.5,
        'satellites': 5,
        'hdop': 1.8,
        'rssi': -60,
        'snr': 5,
        'packetID': 800,
        'battery': 15,
        'date': 'Demo Data',
        'time': 'Live Demo',
        'receivedAt': now,
        'isDummy': true,
      },
    ];

    return dummyList
        .map((data) => Cow.fromFirebase(data['cowId'] as String, data, boundary: activeBoundary))
        .toList();
  }

  /// Fetches live cows from Firebase Realtime Database
  Future<List<Cow>> fetchCows({bool enableDummyData = true, List<LatLng>? boundary}) async {
    final activeBoundary = boundary ?? AppConstants.initialBoundary;
    final List<Cow> firebaseCows = [];

    try {
      final response = await _client
          .get(Uri.parse(FirebaseConfig.cowsEndpoint))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 && response.body.isNotEmpty && response.body != 'null') {
        final dynamic decoded = jsonDecode(response.body);

        if (decoded is Map<String, dynamic>) {
          decoded.forEach((cowId, cowData) {
            if (cowData is Map<String, dynamic>) {
              firebaseCows.add(
                Cow.fromFirebase(cowId, cowData, boundary: activeBoundary),
              );
            }
          });
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error reading Firebase RTDB cows: $e');
      }
    }

    if (enableDummyData) {
      final dummyCows = getDummyCows(boundary: activeBoundary);
      return [...firebaseCows, ...dummyCows];
    }

    return firebaseCows;
  }

  /// Adds or updates a cow in Firebase Realtime Database
  Future<bool> addCow(Cow cow) async {
    try {
      final response = await _client.put(
        Uri.parse(FirebaseConfig.cowDetailEndpoint(cow.cowId)),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(cow.toJson()),
      );
      return response.statusCode == 200;
    } catch (e) {
      if (kDebugMode) {
        print('Error writing cow to Firebase: $e');
      }
      return false;
    }
  }

  /// Deletes a cow from Firebase Realtime Database
  Future<bool> deleteCow(String cowId) async {
    try {
      final response = await _client.delete(
        Uri.parse(FirebaseConfig.cowDetailEndpoint(cowId)),
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      if (kDebugMode) {
        print('Error deleting cow from Firebase: $e');
      }
      return false;
    }
  }
}