import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../providers/auth_provider.dart';
import '../../../providers/hero_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/validators.dart';
import '../../../services/image_picker_service.dart';

class AddHeroSheet extends StatefulWidget {
  const AddHeroSheet({super.key});

  @override
  State<AddHeroSheet> createState() => _AddHeroSheetState();
}

class _AddHeroSheetState extends State<AddHeroSheet> {
  final _formKey = GlobalKey<FormState>();
  final _heroNameController = TextEditingController();
  final _professionController = TextEditingController();
  final _storyController = TextEditingController();

  XFile? _selectedImage;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _heroNameController.dispose();
    _professionController.dispose();
    _storyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget displaySelectedImage() {
      if (_selectedImage == null) return const SizedBox();

      if (kIsWeb) {
        return Image.network(
          _selectedImage!.path,
          width: double.infinity,
          fit: BoxFit.contain,
        );
      } else {
        return Image.file(
          File(_selectedImage!.path),
          width: double.infinity,
          fit: BoxFit.contain,
        );
      }
    }

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Share a Hero Story',
                      style: GoogleFonts.lora(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Tell us about someone who inspires you',
                  style: GoogleFonts.openSans(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 20),

                // Hero Name
                TextFormField(
                  controller: _heroNameController,
                  decoration: const InputDecoration(
                    labelText: 'Hero Name',
                    hintText: 'e.g., Ramesh Kumar',
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: Validators.name,
                ),
                const SizedBox(height: 16),

                // Profession (FREE TEXT)
                TextFormField(
                  controller: _professionController,
                  decoration: const InputDecoration(
                    labelText: 'Profession',
                    hintText: 'e.g., Street Vendor, Nurse, Farmer',
                    prefixIcon: Icon(Icons.work),
                  ),
                  validator: (value) =>
                      Validators.required(value, fieldName: 'Profession'),
                ),
                const SizedBox(height: 16),

                // Story
                TextFormField(
                  controller: _storyController,
                  decoration: const InputDecoration(
                    labelText: 'Their Story',
                    hintText: 'Share what makes them special...',
                    prefixIcon: Icon(Icons.edit),
                    alignLabelWithHint: true,
                  ),
                  maxLines: 5,
                  maxLength: 500,
                  validator: Validators.story,
                ),
                const SizedBox(height: 16),

                // Image Upload Area
                InkWell(
                  onTap: _pickImage,
                  child: Container(
                    // Dynamic height constraint
                    height: _selectedImage != null ? null : 150,
                    constraints: _selectedImage != null
                        ? const BoxConstraints(maxHeight: 300)
                        : null,
                    decoration: BoxDecoration(
                      color: AppColors.grey100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _selectedImage != null
                            ? AppColors.primaryTeal
                            : AppColors.grey300,
                        width: _selectedImage != null ? 2 : 1,
                      ),
                    ),
                    child: _selectedImage != null
                        ? Stack(
                            children: [
                              Center(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: displaySelectedImage(),
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Colors.black54,
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    icon: const Icon(
                                      Icons.close,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _selectedImage = null;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate,
                                size: 40,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Tap to Select Image',
                                style: GoogleFonts.openSans(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 24),

                // Submit Button
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitHeroStory,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Share Story'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    FocusScope.of(context).unfocus();
    final file = await ImagePickerService().pickImageFromGallery();
    if (file != null) {
      setState(() {
        _selectedImage = file;
      });
    }
  }

  Future<void> _submitHeroStory() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an image'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    final currentUser = context.read<AuthProvider>().currentUser;
    if (currentUser == null) {
      setState(() {
        _isSubmitting = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You must be logged in to share a story!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final success = await context.read<HeroProvider>().addHeroPost(
          userId: currentUser.id,
          userName: currentUser.name,
          userAvatarUrl: currentUser.avatarUrl,
          heroName: _heroNameController.text.trim(),
          profession: _professionController.text.trim(),
          story: _storyController.text.trim(),
          imageUrl: _selectedImage!.path,
        );

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    if (success) {
      // IMPORTANT: Passing context here triggers badge check!
      context.read<AuthProvider>().incrementPostsCount(context);
      
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Hero story shared successfully! 🎉'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to share story. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}