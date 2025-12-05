import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/theme_provider.dart';
import '../../core/constants/app_colors.dart';

class ThemeSettingsScreen extends StatelessWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Theme',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          _buildRadioTile(
            title: 'System Default',
            value: ThemeMode.system,
            groupValue: themeProvider.themeMode,
            onChanged: (val) => themeProvider.setThemeMode(val!),
          ),
          _buildRadioTile(
            title: 'Light Mode',
            value: ThemeMode.light,
            groupValue: themeProvider.themeMode,
            onChanged: (val) => themeProvider.setThemeMode(val!),
          ),
          _buildRadioTile(
            title: 'Dark Mode',
            value: ThemeMode.dark,
            groupValue: themeProvider.themeMode,
            onChanged: (val) => themeProvider.setThemeMode(val!),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioTile({
    required String title,
    required ThemeMode value,
    required ThemeMode groupValue,
    required Function(ThemeMode?) onChanged,
  }) {
    return RadioListTile<ThemeMode>(
      title: Text(
        title,
        style: GoogleFonts.openSans(fontSize: 16),
      ),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: AppColors.primaryTeal,
    );
  }
}