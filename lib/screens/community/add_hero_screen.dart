import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';

class AddHeroScreen extends StatefulWidget {
  const AddHeroScreen({super.key});

  @override
  State<AddHeroScreen> createState() => _AddHeroScreenState();
}

class _AddHeroScreenState extends State<AddHeroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _heroNameController = TextEditingController();
  final _storyController = TextEditingController();
  String? _selectedProfession;
  String? _imageUrl;

  @override
  void dispose() {
    _heroNameController.dispose();
    _storyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Share a Hero Story',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Tell us about a local hero who inspires you',
                style: GoogleFonts.openSans(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 24),

              // Hero Name
              TextFormField(
                controller: _heroNameController,
                decoration: const InputDecoration(
                  labelText: 'Hero Name',
                  hintText: 'Enter the hero\'s name',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter hero name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Profession Dropdown
              DropdownButtonFormField<String>(
                initialValue: _selectedProfession,
                decoration: const InputDecoration(
                  labelText: 'Profession',
                  hintText: 'Select profession',
                  prefixIcon: Icon(Icons.work),
                ),
                items: const [
                  DropdownMenuItem(value: 'Sanitation Worker', child: Text('Sanitation Worker')),
                  DropdownMenuItem(value: 'Street Vendor', child: Text('Street Vendor')),
                  DropdownMenuItem(value: 'Construction Daily Wager', child: Text('Construction Daily Wager')),
                  DropdownMenuItem(value: 'Domestic Worker', child: Text('Domestic Worker')),
                  DropdownMenuItem(value: 'Delivery Personnel', child: Text('Delivery Personnel')),
                  DropdownMenuItem(value: 'Security Guard', child: Text('Security Guard')),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedProfession = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a profession';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Story
              TextFormField(
                controller: _storyController,
                decoration: const InputDecoration(
                  labelText: 'Their Story',
                  hintText: 'Share what makes them a hero...',
                  prefixIcon: Icon(Icons.edit),
                  alignLabelWithHint: true,
                ),
                maxLines: 6,
                maxLength: 500,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please share the hero\'s story';
                  }
                  if (value.length < 20) {
                    return 'Story must be at least 20 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Image Upload (Mock)
              InkWell(
                onTap: () {
                  // Mock image selection
                  setState(() {
                    _imageUrl = 'https://picsum.photos/400/300';
                  });
                },
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: AppColors.grey100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.grey300),
                  ),
                  child: _imageUrl != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            _imageUrl!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate, size: 48, color: Colors.grey[400]),
                            const SizedBox(height: 8),
                            Text(
                              'Tap to Upload Photo',
                              style: GoogleFonts.openSans(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 24),

              // Submit Button
              ElevatedButton(
                onPressed: _submitHeroStory,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Share Story'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitHeroStory() {
    if (_formKey.currentState!.validate()) {
      if (_imageUrl == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please upload a photo')),
        );
        return;
      }

      // Submit logic here
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hero story shared successfully!')),
      );
    }
  }
}