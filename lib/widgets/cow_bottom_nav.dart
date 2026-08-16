import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../utils/constants.dart';

class CowBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CowBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<NavItemData> items = [
      NavItemData(
        icon: Icons.map_outlined,
        activeIcon: Icons.map,
        label: 'Map',
      ),
      NavItemData(
        icon: FontAwesomeIcons.cow,
        activeIcon: FontAwesomeIcons.cow,
        label: 'Cows',
        isFontAwesome: true,
      ),
      NavItemData(
        icon: Icons.sensors_outlined,
        activeIcon: Icons.sensors,
        label: 'Devices',
      ),
      NavItemData(
        icon: Icons.notifications_none_rounded,
        activeIcon: Icons.notifications_rounded,
        label: 'Alerts',
      ),
    ];

    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        border: const Border(
          top: BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: List.generate(
          items.length,
          (index) {
            final item = items[index];
            final bool isActive = currentIndex == index;

            return Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => onTap(index),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    /// Top active indicator bar
                    Positioned(
                      top: 0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: isActive ? 46 : 0,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// Active icon background pill
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          padding: EdgeInsets.symmetric(
                            horizontal: isActive ? 12 : 8,
                            vertical: isActive ? 5 : 3,
                          ),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.primaryTint
                                : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                            ),
                          ),
                          child: item.isFontAwesome
                              ? FaIcon(
                                  isActive ? item.activeIcon : item.icon,
                                  size: isActive ? 18 : 17,
                                  color: isActive
                                      ? AppColors.primary
                                      : AppColors.textMuted,
                                )
                              : Icon(
                                  isActive ? item.activeIcon : item.icon,
                                  size: isActive ? 21 : 20,
                                  color: isActive
                                      ? AppColors.primary
                                      : AppColors.textMuted,
                                ),
                        ),

                        const SizedBox(height: 2),

                        /// Tab Label
                        Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight:
                                isActive ? FontWeight.w600 : FontWeight.w500,
                            color: isActive
                                ? AppColors.primary
                                : AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class NavItemData {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isFontAwesome;

  NavItemData({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.isFontAwesome = false,
  });
}
