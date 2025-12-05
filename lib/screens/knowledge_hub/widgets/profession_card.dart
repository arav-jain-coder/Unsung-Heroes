import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../data/models/profession_info.dart';
import '../../../providers/hero_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../profession_detail_screen.dart';

class ProfessionCard extends StatefulWidget {
  final ProfessionInfo profession;

  const ProfessionCard({super.key, required this.profession});

  @override
  State<ProfessionCard> createState() => _ProfessionCardState();
}

class _ProfessionCardState extends State<ProfessionCard> {
  final bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          context.read<HeroProvider>().incrementProfessionView(widget.profession.id);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfessionDetailScreen(
                profession: widget.profession,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.profession.title,
                      style: GoogleFonts.lora(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: colorScheme.primary,
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Category Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryTeal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.profession.category,
                  style: GoogleFonts.openSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryTeal,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Description
              Text(
                widget.profession.description,
                style: GoogleFonts.openSans(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.grey[800],
                ),
                maxLines: _isExpanded ? null : 3,
                overflow: _isExpanded ? null : TextOverflow.ellipsis,
              ),

              // Learn More Button when collapsed
              if (!_isExpanded) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Learn More',
                      style: GoogleFonts.openSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward,
                      size: 16,
                      color: colorScheme.secondary,
                    ),
                  ],
                ),
              ],

              // Expanded content
              if (_isExpanded) ...[
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 16),

                // Hardships Section
                _buildSection(
                  context,
                  icon: Icons.warning_amber_rounded,
                  title: 'Hardships They Face',
                  content: widget.profession.hardships,
                  color: colorScheme.secondary,
                ),

                const SizedBox(height: 20),

                // Respect Tip Section
                _buildSection(
                  context,
                  icon: Icons.favorite_rounded,
                  title: 'How to Show Respect',
                  content: widget.profession.respectTip,
                  color: colorScheme.primary,
                ),

                const SizedBox(height: 16),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // Share profession
                        },
                        icon: const Icon(Icons.share, size: 18),
                        label: const Text('Share'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProfessionDetailScreen(
                                profession: widget.profession,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        child: const Text('View Details'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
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
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.lora(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: GoogleFonts.openSans(
            fontSize: 14,
            height: 1.6,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}