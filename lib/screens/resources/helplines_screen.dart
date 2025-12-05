import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/resource_model.dart';
import 'widgets/helpline_tile.dart';

class HelplinesScreen extends StatelessWidget {
  const HelplinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final helplines = _getMockHelplines();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Helplines',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: helplines.length,
        itemBuilder: (context, index) {
          return HelplineTile(resource: helplines[index]);
        },
      ),
    );
  }

  List<ResourceModel> _getMockHelplines() {
    return [
      ResourceModel(
        id: '1',
        type: ResourceType.helpline,
        title: 'Labor Rights Helpline',
        description: '24/7 support for labor disputes and queries',
        contactNumber: '1800-111-2222',
        categories: ['emergency', 'labor'],
        createdAt: DateTime.now(),
      ),
      ResourceModel(
        id: '2',
        type: ResourceType.helpline,
        title: 'Worker Welfare Hotline',
        description: 'Assistance with health and safety issues',
        contactNumber: '1800-333-4444',
        categories: ['health', 'safety'],
        createdAt: DateTime.now(),
      ),
    ];
  }
}