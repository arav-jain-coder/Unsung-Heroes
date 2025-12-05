import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/campaign_model.dart';
import '../../core/constants/app_colors.dart';
import 'widgets/campaign_progress.dart';

class CampaignDetailScreen extends StatelessWidget {
  final CampaignModel campaign;

  const CampaignDetailScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                campaign.title,
                style: GoogleFonts.lora(fontWeight: FontWeight.bold),
              ),
              background: Image.network(
                campaign.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Campaign Progress
                  CampaignProgress(campaign: campaign),
                  const SizedBox(height: 24),

                  // Description
                  Text(
                    'About This Campaign',
                    style: GoogleFonts.lora(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    campaign.description,
                    style: GoogleFonts.openSans(
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tags
                  Wrap(
                    spacing: 8,
                    children: campaign.tags.map((tag) {
                      return Chip(
                        label: Text(tag),
                        backgroundColor: AppColors.grey200,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),

                  // Join Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Join campaign logic
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Joined campaign!')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Join Campaign'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}