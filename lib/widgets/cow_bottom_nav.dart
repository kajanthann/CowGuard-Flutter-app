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

  final List<_BottomNavItem> items = const [
    _BottomNavItem(
      icon: Icons.location_on_outlined,
      activeIcon: Icons.location_on,
      label: "Map",
    ),
    _BottomNavItem(
      icon: FontAwesomeIcons.cow,
      activeIcon: FontAwesomeIcons.cow,
      label: "Cows",
    ),
    _BottomNavItem(
      icon: Icons.sensors_outlined,
      activeIcon: Icons.sensors,
      label: "Devices",
    ),
    _BottomNavItem(
      icon: Icons.notifications_none,
      activeIcon: Icons.notifications,
      label: "Alerts",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        border: Border(
          top: BorderSide(
            color: Colors.grey.shade200,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          )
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
                onTap: () {
                  onTap(index);
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    /// Active top indicator
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 300),
                      top: 0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: isActive ? 50 : 0,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// Icon background
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: EdgeInsets.symmetric(
                            horizontal: isActive ? 14 : 12,
                            vertical: isActive ? 7 : 5,
                          ),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.primary.withOpacity(0.15)
                                : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(22),
                              bottomRight: Radius.circular(22),
                            ),
                          ),
                          child: item.icon is IconData
                              ? Icon(
                                  isActive ? item.activeIcon : item.icon,
                                  size: 22,
                                  color: isActive
                                      ? AppColors.primary
                                      : AppColors.textLight,
                                )
                              : FaIcon(
                                  isActive ? item.activeIcon : item.icon,
                                  size: 22,
                                  color: isActive
                                      ? AppColors.primary
                                      : AppColors.textLight,
                                ),
                        ),

                        const SizedBox(height: 3),

                        /// Label
                        Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: isActive
                                ? AppColors.primary
                                : AppColors.textLight,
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

class _BottomNavItem {
  final IconData icon;

  final IconData activeIcon;

  final String label;

  const _BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}
