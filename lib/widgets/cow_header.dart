import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/constants.dart';

class CowHeader extends StatelessWidget implements PreferredSizeWidget {
  final int alertCount;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  const CowHeader({
    super.key,
    this.alertCount = 0,
    this.onNotificationTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 0.5,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      titleSpacing: 16,
      title: Row(
        children: [
          /// Swisscows Brand Logo
          SvgPicture.asset(
            'assets/icons/swisscows.svg',
            width: 28,
            height: 28,
            colorFilter: const ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.pets,
              size: 26,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 8),

          /// Divider line
          Container(
            width: 2,
            height: 26,
            color: AppColors.borderMedium,
          ),

          const SizedBox(width: 8),

          /// Logo Text with Electrolize Font
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Cow',
                  style: GoogleFonts.electrolize(
                    color: AppColors.primary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                TextSpan(
                  text: 'Guard',
                  style: GoogleFonts.electrolize(
                    color: AppColors.textMuted,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        /// Notification Icon Button with Dynamic Badge
        Padding(
          padding: const EdgeInsets.only(right: 6),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.textDark,
                    size: 22,
                  ),
                  onPressed: onNotificationTap,
                  tooltip: 'Alerts',
                ),
              ),
              if (alertCount > 0)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.danger,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Text(
                      alertCount > 9 ? '9+' : '$alertCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        /// Profile Circle Button
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryBg,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primaryBorder,
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.account_circle,
                color: AppColors.primary,
                size: 26,
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: AppColors.border,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}