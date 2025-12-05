import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'About',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryTeal.withOpacity(0.1),
              ),
              child: const Icon(
                Icons.favorite,
                size: 64,
                color: AppColors.primaryTeal,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'UnsungHeroes',
              style: GoogleFonts.lora(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Version 1.0.0',
              style: GoogleFonts.openSans(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'UnsungHeroes is dedicated to recognizing, respecting, and supporting the backbone of our society. We believe every profession deserves dignity and every worker deserves gratitude.',
              textAlign: TextAlign.center,
              style: GoogleFonts.openSans(
                fontSize: 15,
                height: 1.6,
                color: Colors.grey[800],
              ),
            ),
            const Spacer(),
            Text(
              '© 2024 UnsungHeroes Inc.',
              style: GoogleFonts.openSans(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}