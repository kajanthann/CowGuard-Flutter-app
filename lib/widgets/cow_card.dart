import 'package:flutter/material.dart';
import '../models/cow.dart';
import '../utils/constants.dart';

class CowCard extends StatelessWidget {
  final Cow cow;
  final VoidCallback onMapTap;
  final VoidCallback onDeleteTap;

  const CowCard({
    super.key,
    required this.cow,
    required this.onMapTap,
    required this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row: Cow Name & ID + Inside/Outside Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cow.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    cow.cowId,
                    style: const TextStyle(
                      fontSize: 12,
                      fontFamily: 'monospace',
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: cow.inside ? AppColors.primaryTint : AppColors.dangerTint,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  cow.inside ? 'Inside' : 'Outside',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: cow.inside ? AppColors.primaryDark : AppColors.danger,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// Breed Info
          Text(
            'Breed: ${cow.breed.isNotEmpty ? cow.breed : 'Native'}',
            style: const TextStyle(fontSize: 13, color: AppColors.textBody),
          ),

          const SizedBox(height: 6),

          /// Metrics Row: Battery + Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.battery_5_bar_rounded,
                    size: 17,
                    color: cow.battery <= AppConstants.lowBatteryThreshold
                        ? AppColors.danger
                        : AppColors.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${cow.battery}%',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Text(
                    'Status: ',
                    style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                  ),
                  Text(
                    cow.status,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: cow.status == 'Online' ? AppColors.primary : AppColors.danger,
                    ),
                  ),
                ],
              ),
            ],
          ),

          if (cow.status == 'Offline') ...[
            const SizedBox(height: 4),
            Text(
              'Last seen: ${cow.lastSeenText}',
              style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
            ),
          ],

          const Divider(height: 20, color: AppColors.border),

          /// Action Buttons: Map & Delete
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: onMapTap,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 16, color: Colors.blue),
                      SizedBox(width: 4),
                      Text(
                        'Map',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: onDeleteTap,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline, size: 16, color: AppColors.danger),
                      SizedBox(width: 4),
                      Text(
                        'Delete',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.danger,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}