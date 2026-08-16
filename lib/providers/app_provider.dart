import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import '../models/cow.dart';
import '../models/device.dart';
import '../models/alert.dart';
import '../services/firebase_service.dart';
import '../utils/constants.dart';
import '../utils/geo_utils.dart';

class AppProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  final List<LatLng> _boundary = AppConstants.initialBoundary;
  List<Cow> _cows = [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _enableDummyData = true;

  Timer? _pollingTimer;
  Timer? _relativeTimeTimer;

  AppProvider() {
    init();
  }

  // --- Getters ---
  List<LatLng> get boundary => _boundary;
  List<Cow> get cows => _cows;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get enableDummyData => _enableDummyData;

  /// Enriched cows with real-time inside/outside boundary status
  List<Cow> get enrichedCows {
    return _cows.map((cow) {
      final bool isInside = GeoUtils.isInsideBoundary(cow.coordinates, _boundary);
      return cow.copyWith(inside: isInside);
    }).toList();
  }

  List<Cow> get insideCows => enrichedCows.where((c) => c.inside).toList();
  List<Cow> get outsideCows => enrichedCows.where((c) => !c.inside).toList();
  List<Cow> get lowBatteryCows =>
      enrichedCows.where((c) => c.battery <= AppConstants.lowBatteryThreshold).toList();

  int get totalCows => enrichedCows.length;
  int get insideCount => insideCows.length;
  int get outsideCount => outsideCows.length;
  int get lowBatteryCount => lowBatteryCows.length;

  double get areaM2 => GeoUtils.polygonAreaM2(_boundary);
  double get areaAcres => GeoUtils.polygonAreaAcres(areaM2);

  List<DeviceItem> get devices => cows.map(DeviceItem.fromCow).toList();
  List<AlertItem> get alerts => AlertItem.generateFromCows(enrichedCows);

  void init() {
    // Initial fetch
    fetchData();

    // Start background sync every 5 seconds
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      fetchData(silent: true);
    });

    // Refresh relative timestamp text every 10 seconds
    _relativeTimeTimer?.cancel();
    _relativeTimeTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      _updateRelativeTimes();
    });
  }

  Future<void> fetchData({bool silent = false}) async {
    if (!silent) {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
    }

    try {
      final fetchedCows = await _firebaseService.fetchCows(
        enableDummyData: _enableDummyData,
        boundary: _boundary,
      );

      _cows = fetchedCows;
      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to load data: $e';
      notifyListeners();
    }
  }

  void _updateRelativeTimes() {
    if (_cows.isEmpty) return;

    _cows = _cows.map((cow) {
      final String updatedText =
          GeoUtils.formatRelativeTime(cow.receivedAt, cow.date, cow.time);
      final bool online = GeoUtils.isOnline(cow.receivedAt);
      return cow.copyWith(
        lastSeenText: updatedText,
        status: online ? 'Online' : 'Offline',
      );
    }).toList();

    notifyListeners();
  }

  Future<bool> addCow({
    required String cowId,
    required String name,
    required String breed,
    required String deviceId,
    double? lat,
    double? lng,
  }) async {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final double cowLat = lat ?? (_boundary.isNotEmpty ? _boundary.first.latitude : 6.8525);
    final double cowLng = lng ?? (_boundary.isNotEmpty ? _boundary.first.longitude : 79.9035);

    final newCow = Cow(
      id: cowId,
      cowId: cowId,
      name: name.isNotEmpty ? name : cowId,
      breed: breed.isNotEmpty ? breed : 'Native',
      deviceId: deviceId.isNotEmpty ? deviceId : cowId,
      lat: cowLat,
      lng: cowLng,
      altitude: 20.0,
      speed: 0.0,
      satellites: 8,
      hdop: 1.0,
      packetID: 100,
      rssi: '-30',
      snr: '10',
      date: DateTime.now().toString().split(' ').first,
      time: DateTime.now().toString().split(' ').last.substring(0, 8),
      receivedAt: now,
      battery: 100,
      status: 'Online',
      lastSeenDate: DateTime.now().toString().split(' ').first,
      lastSeenTime: DateTime.now().toString().split(' ').last.substring(0, 8),
      lastSeenText: 'Just now',
      inside: GeoUtils.isInsideBoundary(LatLng(cowLat, cowLng), _boundary),
      isDummy: true,
    );

    // Add locally immediately for snappy UX
    _cows = [..._cows, newCow];
    notifyListeners();

    // Persist to Firebase RTDB
    await _firebaseService.addCow(newCow);
    return true;
  }

  Future<bool> deleteCow(String cowId) async {
    _cows = _cows.where((c) => c.cowId != cowId).toList();
    notifyListeners();

    await _firebaseService.deleteCow(cowId);
    return true;
  }

  void toggleDummyData(bool enable) {
    _enableDummyData = enable;
    fetchData();
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    _relativeTimeTimer?.cancel();
    super.dispose();
  }
}
