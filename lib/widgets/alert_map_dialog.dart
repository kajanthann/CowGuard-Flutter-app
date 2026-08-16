import 'package:flutter/material.dart';
import '../models/alert.dart';
import '../utils/constants.dart';
import 'farm_map_view.dart';

class AlertMapDialog extends StatelessWidget {
  final AlertItem alert;

  const AlertMapDialog({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final bool hasGps = alert.cow.lat != 0 && alert.cow.lng != 0;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: double.infinity,
        height: 520,
        color: Colors.white,
        child: Column(
          children: [
            /// Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${alert.cowId} (${alert.cowName})',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        Text(
                          alert.messages.join(', '),
                          style: const TextStyle(fontSize: 12, color: AppColors.danger),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20, color: AppColors.textMuted),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            /// Map or No-GPS placeholder
            Expanded(
              child: hasGps
                  ? FarmMapView(
                      mode: MapDisplayMode.alert,
                      alertLocation: alert.cow.coordinates,
                      alertTitle: alert.cowId,
                      alertMessage: alert.messages.join(', '),
                      showControls: false,
                      interactive: true,
                    )
                  : const Center(
                      child: Text(
                        'GPS Location Not Available',
                        style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                      ),
                    ),
            ),

            /// Footer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${alert.cow.lastSeenDate} ${alert.cow.lastSeenTime}',
                    style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: alert.isCritical ? AppColors.dangerBg : AppColors.warningBg,
                      border: Border.all(
                        color: alert.isCritical ? AppColors.dangerBorder : AppColors.warningBorder,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      alert.severity.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: alert.isCritical ? AppColors.danger : AppColors.warning,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
