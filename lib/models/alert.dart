import 'cow.dart';

class AlertItem {
  final String id;
  final String cowId;
  final String cowName;
  final Cow cow;
  final List<String> messages;
  final String severity; // "critical" | "warning"

  const AlertItem({
    required this.id,
    required this.cowId,
    required this.cowName,
    required this.cow,
    required this.messages,
    required this.severity,
  });

  bool get isCritical => severity == 'critical';

  static List<AlertItem> generateFromCows(List<Cow> cows) {
    final List<AlertItem> alerts = [];

    for (final cow in cows) {
      final List<String> messages = [];
      String severity = 'warning';

      if (!cow.inside) {
        messages.add('Cow has left the farm boundary');
        severity = 'critical';
      }

      if (cow.battery < 20) {
        messages.add('Battery dropped to ${cow.battery}%');
      }

      if (cow.status == 'Offline') {
        messages.add('Device disconnected from network');
        severity = 'critical';
      }

      if (cow.lat == 0 || cow.lng == 0) {
        messages.add('GPS signal not detected');
      }

      if (cow.speed > 60) {
        messages.add('Unusual high speed detected');
        severity = 'critical';
      }

      if (messages.isNotEmpty) {
        alerts.add(
          AlertItem(
            id: cow.cowId,
            cowId: cow.cowId,
            cowName: cow.name,
            cow: cow,
            messages: messages,
            severity: severity,
          ),
        );
      }
    }

    return alerts;
  }
}