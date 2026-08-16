import 'package:latlong2/latlong.dart';
import '../utils/geo_utils.dart';

class Cow {
  final String id;
  final String cowId;
  final String name;
  final String breed;
  final String deviceId;
  final double lat;
  final double lng;
  final double altitude;
  final double speed;
  final int satellites;
  final double hdop;
  final int packetID;
  final String rssi;
  final String snr;
  final String date;
  final String time;
  final int receivedAt;
  final int battery;
  final String status;
  final String lastSeenDate;
  final String lastSeenTime;
  final String lastSeenText;
  final bool inside;
  final bool isDummy;

  const Cow({
    required this.id,
    required this.cowId,
    required this.name,
    required this.breed,
    required this.deviceId,
    required this.lat,
    required this.lng,
    required this.altitude,
    required this.speed,
    required this.satellites,
    required this.hdop,
    required this.packetID,
    required this.rssi,
    required this.snr,
    required this.date,
    required this.time,
    required this.receivedAt,
    required this.battery,
    required this.status,
    required this.lastSeenDate,
    required this.lastSeenTime,
    required this.lastSeenText,
    required this.inside,
    this.isDummy = false,
  });

  LatLng get coordinates => LatLng(lat, lng);

  factory Cow.fromFirebase(String cowId, Map<String, dynamic> data, {List<LatLng>? boundary}) {
    final double latitude = (data['latitude'] is num)
        ? (data['latitude'] as num).toDouble()
        : double.tryParse(data['latitude']?.toString() ?? '0') ?? 0.0;

    final double longitude = (data['longitude'] is num)
        ? (data['longitude'] as num).toDouble()
        : double.tryParse(data['longitude']?.toString() ?? '0') ?? 0.0;

    final double altitude = (data['altitude'] is num)
        ? (data['altitude'] as num).toDouble()
        : double.tryParse(data['altitude']?.toString() ?? '0') ?? 0.0;

    final double speed = (data['speed'] is num)
        ? (data['speed'] as num).toDouble()
        : double.tryParse(data['speed']?.toString() ?? '0') ?? 0.0;

    final int satellites = (data['satellites'] is num)
        ? (data['satellites'] as num).toInt()
        : int.tryParse(data['satellites']?.toString() ?? '0') ?? 0;

    final double hdop = (data['hdop'] is num)
        ? (data['hdop'] as num).toDouble()
        : double.tryParse(data['hdop']?.toString() ?? '0') ?? 0.0;

    final int packetID = (data['packetID'] is num)
        ? (data['packetID'] as num).toInt()
        : int.tryParse(data['packetID']?.toString() ?? '0') ?? 0;

    final int receivedAt = (data['receivedAt'] is num)
        ? (data['receivedAt'] as num).toInt()
        : int.tryParse(data['receivedAt']?.toString() ?? '0') ?? 0;

    final int battery = (data['battery'] is num)
        ? (data['battery'] as num).toInt()
        : int.tryParse(data['battery']?.toString() ?? '100') ?? 100;

    final String date = data['date']?.toString() ?? '-';
    final String time = data['time']?.toString() ?? '-';

    final bool online = GeoUtils.isOnline(receivedAt);
    final String lastSeenText = GeoUtils.formatRelativeTime(receivedAt, date, time);

    final bool inside = boundary != null
        ? GeoUtils.isInsideBoundary(LatLng(latitude, longitude), boundary)
        : true;

    return Cow(
      id: cowId,
      cowId: cowId,
      name: data['name']?.toString().isNotEmpty == true
          ? data['name'].toString()
          : cowId,
      breed: data['breed']?.toString().isNotEmpty == true
          ? data['breed'].toString()
          : 'Native',
      deviceId: data['deviceId']?.toString().isNotEmpty == true
          ? data['deviceId'].toString()
          : cowId,
      lat: latitude,
      lng: longitude,
      altitude: altitude,
      speed: speed,
      satellites: satellites,
      hdop: hdop,
      packetID: packetID,
      rssi: data['rssi']?.toString() ?? '-',
      snr: data['snr']?.toString() ?? '-',
      date: date,
      time: time,
      receivedAt: receivedAt,
      battery: battery,
      status: online ? 'Online' : 'Offline',
      lastSeenDate: date,
      lastSeenTime: time,
      lastSeenText: lastSeenText,
      inside: inside,
      isDummy: data['isDummy'] == true,
    );
  }

  Cow copyWith({
    String? name,
    String? breed,
    String? deviceId,
    double? lat,
    double? lng,
    int? battery,
    String? status,
    String? lastSeenText,
    bool? inside,
  }) {
    return Cow(
      id: id,
      cowId: cowId,
      name: name ?? this.name,
      breed: breed ?? this.breed,
      deviceId: deviceId ?? this.deviceId,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      altitude: altitude,
      speed: speed,
      satellites: satellites,
      hdop: hdop,
      packetID: packetID,
      rssi: rssi,
      snr: snr,
      date: date,
      time: time,
      receivedAt: receivedAt,
      battery: battery ?? this.battery,
      status: status ?? this.status,
      lastSeenDate: lastSeenDate,
      lastSeenTime: lastSeenTime,
      lastSeenText: lastSeenText ?? this.lastSeenText,
      inside: inside ?? this.inside,
      isDummy: isDummy,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cowId': cowId,
      'name': name,
      'breed': breed,
      'deviceId': deviceId,
      'latitude': lat,
      'longitude': lng,
      'altitude': altitude,
      'speed': speed,
      'satellites': satellites,
      'hdop': hdop,
      'packetID': packetID,
      'rssi': rssi,
      'snr': snr,
      'date': date,
      'time': time,
      'receivedAt': receivedAt,
      'battery': battery,
      'isDummy': isDummy,
    };
  }
}