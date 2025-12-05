import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/profession_info.dart';
import '../../core/constants/app_colors.dart';

class ProfessionDetailScreen extends StatelessWidget {
  final ProfessionInfo profession;

  const ProfessionDetailScreen({
    super.key,
    required this.profession,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                profession.title,
                style: GoogleFonts.lora(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    profession.iconUrl ?? 'https://picsum.photos/400/300',
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primaryTeal.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      profession.category,
                      style: GoogleFonts.openSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryTeal,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Description Section
                  _buildSection(
                    context,
                    icon: Icons.info_outline,
                    title: 'Who They Are',
                    content: profession.description,
                    color: AppColors.primaryTeal,
                  ),
                  const SizedBox(height: 24),

                  // Hardships Section
                  _buildSection(
                    context,
                    icon: Icons.warning_amber_rounded,
                    title: 'Hardships They Face',
                    content: profession.hardships,
                    color: AppColors.terraCotta,
                  ),
                  const SizedBox(height: 24),

                  // Respect Tips Section
                  _buildSection(
                    context,
                    icon: Icons.favorite_rounded,
                    title: 'How to Show Respect',
                    content: profession.respectTip,
                    color: AppColors.primaryTeal,
                  ),
                  const SizedBox(height: 24),

                  // Tags
                  if (profession.tags.isNotEmpty) ...[
                    Text(
                      'Tags',
                      style: GoogleFonts.lora(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: profession.tags.map((tag) {
                        return Chip(
                          label: Text(tag),
                          backgroundColor: AppColors.grey200,
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Share functionality
                          },
                          icon: const Icon(Icons.share),
                          label: const Text('Share'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Take quiz
                          },
                          icon: const Icon(Icons.quiz),
                          label: const Text('Take Quiz'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.lora(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          content,
          style: GoogleFonts.openSans(
            fontSize: 15,
            height: 1.6,
            color: Colors.grey[800],
          ),
        ),
      ],
    );
  }
}