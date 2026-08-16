import 'package:flutter/material.dart';
import '../models/cow.dart';
import '../utils/constants.dart';
import 'farm_map_view.dart';

class CowMapDialog extends StatelessWidget {
  final Cow cow;

  const CowMapDialog({super.key, required this.cow});

  @override
  Widget build(BuildContext context) {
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
            /// Header matching CowMapModal.jsx
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text('🐄', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Text(
                        '${cow.name} · ${cow.cowId}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20, color: AppColors.textMuted),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            /// Map view
            Expanded(
              child: FarmMapView(
                mode: MapDisplayMode.single,
                selectedCow: cow,
                showControls: false,
                interactive: true,
              ),
            ),

            /// Footer matching CowMapModal.jsx
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      text: 'Status: ',
                      style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
                      children: [
                        TextSpan(
                          text: cow.inside ? 'Inside' : 'Outside',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: cow.inside ? AppColors.primary : AppColors.danger,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.battery_charging_full_rounded,
                        size: 16,
                        color: cow.battery <= AppConstants.lowBatteryThreshold
                            ? AppColors.danger
                            : AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Battery: ${cow.battery}%',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ],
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
