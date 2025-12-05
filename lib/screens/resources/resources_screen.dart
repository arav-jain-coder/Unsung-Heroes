import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ngo_directory_screen.dart';
import 'helplines_screen.dart';

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Resources',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildResourceCard(
            context,
            icon: Icons.business,
            title: 'NGO Directory',
            description: 'Find organizations working for workers\' rights',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NgoDirectoryScreen()),
              );
            },
          ),
          _buildResourceCard(
            context,
            icon: Icons.phone,
            title: 'Helplines',
            description: 'Emergency contacts and support numbers',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HelplinesScreen()),
              );
            },
          ),
          _buildResourceCard(
            context,
            icon: Icons.article,
            title: 'Articles & Guides',
            description: 'Educational resources and reading material',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildResourceCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.lora(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.openSans(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}