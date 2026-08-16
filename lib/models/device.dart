import 'cow.dart';

class DeviceItem {
  final String id;
  final String deviceId;
  final String cowId;
  final String cowName;
  final int battery;
  final bool gps;
  final bool lora;
  final String rssi;
  final String snr;
  final String date;
  final String time;
  final String lastSeen;
  final bool isDummy;
  final String status;

  const DeviceItem({
    required this.id,
    required this.deviceId,
    required this.cowId,
    required this.cowName,
    required this.battery,
    required this.gps,
    required this.lora,
    required this.rssi,
    required this.snr,
    required this.date,
    required this.time,
    required this.lastSeen,
    required this.isDummy,
    required this.status,
  });

  factory DeviceItem.fromCow(Cow cow) {
    final bool isOnline = cow.status == 'Online';
    final bool hasGps = isOnline && cow.lat != 0 && cow.lng != 0 && cow.satellites > 0;

    return DeviceItem(
      id: cow.id,
      deviceId: cow.deviceId.isNotEmpty ? cow.deviceId : cow.cowId,
      cowId: cow.cowId,
      cowName: cow.name,
      battery: cow.battery,
      gps: hasGps,
      lora: isOnline,
      rssi: cow.rssi,
      snr: cow.snr,
      date: cow.date,
      time: cow.time,
      lastSeen: cow.lastSeenText,
      isDummy: cow.isDummy,
      status: cow.status,
    );
  }
}