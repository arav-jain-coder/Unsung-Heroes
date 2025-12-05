import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/models/resource_model.dart';
import '../../../core/constants/app_colors.dart';

class HelplineTile extends StatelessWidget {
  final ResourceModel resource;

  const HelplineTile({super.key, required this.resource});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.terraCotta.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.phone, color: AppColors.terraCotta),
        ),
        title: Text(
          resource.title,
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              resource.description,
              style: GoogleFonts.openSans(fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              resource.contactNumber ?? '',
              style: GoogleFonts.openSans(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryTeal,
              ),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.call, color: AppColors.terraCotta),
          onPressed: () {
            _launchPhone(resource.contactNumber ?? '');
          },
        ),
      ),
    );
  }

  void _launchPhone(String number) async {
    final uri = Uri.parse('tel:$number');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}