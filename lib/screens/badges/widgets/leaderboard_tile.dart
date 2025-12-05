import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/user_model.dart';
import '../../../core/constants/app_colors.dart';

class LeaderboardTile extends StatelessWidget {
  final int rank;
  final UserModel user;
  final bool isCurrentUser;

  const LeaderboardTile({
    super.key,
    required this.rank,
    required this.user,
    this.isCurrentUser = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: isCurrentUser ? 3 : 1,
      color: isCurrentUser ? AppColors.primaryTeal.withOpacity(0.1) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isCurrentUser
            ? const BorderSide(color: AppColors.primaryTeal, width: 2)
            : BorderSide.none,
      ),
      child: ListTile(
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              alignment: Alignment.center,
              child: Text(
                '#$rank',
                style: GoogleFonts.lora(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isCurrentUser ? AppColors.primaryTeal : Colors.grey[700],
                ),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundImage: user.avatarUrl != null
                  ? NetworkImage(user.avatarUrl!)
                  : null,
              child: user.avatarUrl == null
                  ? Text(user.name[0])
                  : null,
            ),
          ],
        ),
        title: Text(
          user.name,
          style: GoogleFonts.openSans(
            fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.w600,
          ),
        ),
        subtitle: Text(
          '${user.postsCount} stories shared',
          style: GoogleFonts.openSans(fontSize: 12),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.favorite, size: 16, color: AppColors.terraCotta),
                const SizedBox(width: 4),
                Text(
                  '${user.salutesReceived}',
                  style: GoogleFonts.lora(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}