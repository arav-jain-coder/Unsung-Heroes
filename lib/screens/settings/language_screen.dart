import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock selection
    String selectedLanguage = 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Language',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        children: [
          _buildLanguageTile('English', 'en', selectedLanguage),
          _buildLanguageTile('Hindi (हिंदी)', 'hi', selectedLanguage),
          _buildLanguageTile('Spanish (Español)', 'es', selectedLanguage),
        ],
      ),
    );
  }

  Widget _buildLanguageTile(String title, String code, String selected) {
    final isSelected = code == selected;
    return ListTile(
      title: Text(
        title,
        style: GoogleFonts.openSans(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primaryTeal)
          : null,
      onTap: () {
        // Implement language change logic
      },
    );
  }
}