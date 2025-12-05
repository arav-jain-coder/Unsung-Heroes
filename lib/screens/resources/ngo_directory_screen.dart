import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/resource_model.dart';
import 'widgets/resource_card.dart';

class NgoDirectoryScreen extends StatelessWidget {
  const NgoDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ngos = _getMockNGOs();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'NGO Directory',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: ngos.length,
        itemBuilder: (context, index) {
          return ResourceCard(resource: ngos[index]);
        },
      ),
    );
  }

  List<ResourceModel> _getMockNGOs() {
    return [
      ResourceModel(
        id: '1',
        type: ResourceType.ngo,
        title: 'Workers Rights Foundation',
        description: 'Advocating for fair wages and working conditions for daily wage workers.',
        contactNumber: '+91-1800-123-4567',
        email: 'contact@workersrights.org',
        website: 'https://workersrights.org',
        categories: ['labor rights', 'advocacy'],
        isVerified: true,
        createdAt: DateTime.now(),
      ),
      ResourceModel(
        id: '2',
        type: ResourceType.ngo,
        title: 'Street Vendors Association',
        description: 'Supporting street vendors with legal aid and business resources.',
        contactNumber: '+91-1800-987-6543',
        email: 'help@streetvendors.org',
        website: 'https://streetvendors.org',
        categories: ['vendors', 'support'],
        isVerified: true,
        createdAt: DateTime.now(),
      ),
    ];
  }
}