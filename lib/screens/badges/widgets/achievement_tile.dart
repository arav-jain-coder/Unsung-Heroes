import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/achievement_model.dart';
import '../../../core/constants/app_colors.dart';

class AchievementTile extends StatelessWidget {
  final AchievementModel achievement;

  const AchievementTile({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primaryTeal.withOpacity(0.1),
          child: const Icon(Icons.stars, color: AppColors.primaryTeal),
        ),
        title: Text(
          achievement.title,
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          achievement.description,
          style: GoogleFonts.openSans(fontSize: 12),
        ),
        trailing: Text(
          '+${achievement.points}',
          style: GoogleFonts.openSans(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.terraCotta,
          ),
        ),
      ),
    );
  }
}