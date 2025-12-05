import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';

class CommunityStats extends StatelessWidget {
  const CommunityStats({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data - in real app fetch from provider/API
    const totalStories = '1,240';
    const totalSalutes = '45.6K';
    const activeMembers = '850';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryTeal, AppColors.lightTeal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Total Stories', totalStories),
              Container(width: 1, height: 40, color: Colors.white30),
              _buildStatItem('Total Salutes', totalSalutes),
              Container(width: 1, height: 40, color: Colors.white30),
              _buildStatItem('Active Members', activeMembers),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Together we are creating a culture of respect.',
            style: GoogleFonts.openSans(
              color: Colors.white.withOpacity(0.9),
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.lora(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.openSans(
            fontSize: 11,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}