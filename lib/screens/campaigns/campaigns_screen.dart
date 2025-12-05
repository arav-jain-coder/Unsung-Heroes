import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/campaign_model.dart';
import 'widgets/campaign_card.dart';

class CampaignsScreen extends StatelessWidget {
  const CampaignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock campaigns
    final campaigns = _getMockCampaigns();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Campaigns',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: campaigns.isEmpty
          ? Center(
              child: Text(
                'No active campaigns',
                style: GoogleFonts.openSans(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                // The red error likely happened here if imports were missing
                return CampaignCard(campaign: campaigns[index]);
              },
            ),
    );
  }

  List<CampaignModel> _getMockCampaigns() {
    return [
      CampaignModel(
        id: '1',
        title: 'Respect Every Worker',
        description: 'Join us in spreading awareness about treating all workers with dignity and respect.',
        imageUrl: 'https://picsum.photos/id/10/400/200',
        startDate: DateTime.now().subtract(const Duration(days: 5)),
        endDate: DateTime.now().add(const Duration(days: 25)),
        participantsCount: 450,
        targetParticipants: 1000,
        tags: ['awareness', 'respect'],
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      CampaignModel(
        id: '2',
        title: 'Thank a Sanitation Worker',
        description: 'This month, let\'s celebrate our sanitation heroes. Share your gratitude!',
        imageUrl: 'https://picsum.photos/id/20/400/200',
        startDate: DateTime.now().subtract(const Duration(days: 10)),
        endDate: DateTime.now().add(const Duration(days: 20)),
        participantsCount: 680,
        targetParticipants: 1500,
        tags: ['sanitation', 'gratitude'],
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }
}