import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/badge_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/enums/badge_type.dart';

class BadgeCard extends StatelessWidget {
  final BadgeModel badge;
  final bool isLocked;

  const BadgeCard({
    super.key,
    required this.badge,
    required this.isLocked,
  });

  @override
  Widget build(BuildContext context) {
    final badgeColor = _getBadgeColor(badge.type);

    return Card(
      elevation: isLocked ? 1 : 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isLocked
            ? BorderSide(color: Colors.grey.withValues(alpha: 0.3))
            : BorderSide(color: badgeColor, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image + lock overlay
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(16)),
                    image: DecorationImage(
                      image: NetworkImage(badge.iconUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (isLocked)
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16)),
                      color: Colors.black.withValues(alpha: 0.4),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.lock_outline,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                  )
                else
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      margin: const EdgeInsets.all(6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Unlocked',
                        style: GoogleFonts.openSans(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Text info
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  badge.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.lora(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isLocked ? Colors.grey[700] : badgeColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  badge.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.openSans(
                    fontSize: 11,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getBadgeColor(BadgeType type) {
    switch (type) {
      case BadgeType.bronze:
        return AppColors.badgeBronze;
      case BadgeType.silver:
        return AppColors.badgeSilver;
      case BadgeType.gold:
        return AppColors.badgeGold;
      case BadgeType.platinum:
        return Colors.blueAccent;
      default:
        return AppColors.primaryTeal;
    }
  }
}