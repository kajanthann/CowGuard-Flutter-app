import 'package:flutter/material.dart';
import '../models/alert.dart';
import '../utils/constants.dart';

class AlertCard extends StatelessWidget {
  final AlertItem alert;
  final VoidCallback onViewMapTap;

  const AlertCard({
    super.key,
    required this.alert,
    required this.onViewMapTap,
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
          /// Top Row: Cow ID & Name + Severity Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alert.cowId,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    alert.cowName,
                    style: const TextStyle(fontSize: 12, color: AppColors.textLight),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: alert.isCritical ? AppColors.dangerTint : AppColors.warningBg,
                  border: Border.all(
                    color: alert.isCritical ? AppColors.dangerBorder : AppColors.warningBorder,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  alert.severity,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: alert.isCritical ? AppColors.danger : AppColors.warning,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// Bullet list of alert messages
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: alert.messages.map((message) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                    Expanded(
                      child: Text(
                        message,
                        style: const TextStyle(fontSize: 13, color: AppColors.textBody),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          const Divider(height: 18, color: AppColors.border),

          /// Footer: Status + View Map Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                alert.cow.status,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: alert.cow.status == 'Online' ? AppColors.primary : AppColors.danger,
                ),
              ),
              InkWell(
                onTap: onViewMapTap,
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 16, color: Colors.blue),
                      SizedBox(width: 4),
                      Text(
                        'View Map',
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
            ],
          ),
        ],
      ),
    );
  }
}
