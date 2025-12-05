import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/campaign_model.dart';
import '../../../core/constants/app_colors.dart'; // ✅ This is required here

class CampaignProgress extends StatelessWidget {
  final CampaignModel campaign;

  const CampaignProgress({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${campaign.participantsCount} participants',
              style: GoogleFonts.openSans(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            Text(
              'Goal: ${campaign.targetParticipants}',
              style: GoogleFonts.openSans(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: campaign.progressPercentage,
          backgroundColor: AppColors.grey200,
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryTeal),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 4),
        Text(
          '${(campaign.progressPercentage * 100).toStringAsFixed(0)}% complete',
          style: GoogleFonts.openSans(
            fontSize: 11,
            color: AppColors.primaryTeal,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}