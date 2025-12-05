import 'package:flutter/material.dart';
import '../../../data/models/user_model.dart';
import '../../../core/constants/app_colors.dart';
import 'impact_stat_card.dart';

class PersonalImpact extends StatelessWidget {
  final UserModel user;

  const PersonalImpact({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ImpactStatCard(
                label: 'Stories Shared',
                value: user.postsCount.toString(),
                icon: Icons.edit_note,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ImpactStatCard(
                label: 'Salutes Given',
                value: user.salutesGiven.toString(),
                icon: Icons.favorite,
                color: AppColors.terraCotta,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ImpactStatCard(
                label: 'People Inspired',
                value: user.salutesReceived.toString(),
                icon: Icons.people_outline,
                color: AppColors.primaryTeal,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ImpactStatCard(
                label: 'Badges Earned',
                value: user.badgeIds.length.toString(),
                icon: Icons.emoji_events,
                color: Colors.amber,
              ),
            ),
          ],
        ),
      ],
    );
  }
}