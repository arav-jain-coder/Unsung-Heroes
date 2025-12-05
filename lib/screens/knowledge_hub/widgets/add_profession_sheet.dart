import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../providers/hero_provider.dart';

class AddProfessionSheet extends StatefulWidget {
  const AddProfessionSheet({super.key});

  @override
  State<AddProfessionSheet> createState() => _AddProfessionSheetState();
}

class _AddProfessionSheetState extends State<AddProfessionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _categoryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _hardshipsController = TextEditingController();
  final _respectTipController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _descriptionController.dispose();
    _hardshipsController.dispose();
    _respectTipController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
    });

    final heroProvider = context.read<HeroProvider>();

    final success = await heroProvider.addProfession(
      title: _titleController.text.trim(),
      category: _categoryController.text.trim().isEmpty
          ? 'Others'
          : _categoryController.text.trim(),
      description: _descriptionController.text.trim(),
      hardships: _hardshipsController.text.trim(),
      respectTip: _respectTipController.text.trim(),
    );

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
    });

    if (!success) {
      // Duplicate
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profession already exists.'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profession added to Knowledge Hub!'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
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
                      'Add a Profession',
                      style: GoogleFonts.lora(
                        fontSize: 20,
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
                  'Help the community by adding important professions you know about.',
                  style: GoogleFonts.openSans(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 20),

                // Title
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Profession Title',
                    hintText: 'e.g., Waste Picker, Night Bus Driver',
                    prefixIcon: Icon(Icons.badge),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a profession title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Category
                TextFormField(
                  controller: _categoryController,
                  decoration: const InputDecoration(
                    labelText: 'Category (optional)',
                    hintText: 'e.g., Sanitation, Transport, Healthcare',
                    prefixIcon: Icon(Icons.category),
                  ),
                ),
                const SizedBox(height: 14),

                // Description
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    hintText: 'Who are they and what do they do?',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.info_outline),
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please describe this profession';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Hardships
                TextFormField(
                  controller: _hardshipsController,
                  decoration: const InputDecoration(
                    labelText: 'Hardships (optional)',
                    hintText: 'What challenges do they face?',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.warning_amber),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 14),

                // Respect Tip
                TextFormField(
                  controller: _respectTipController,
                  decoration: const InputDecoration(
                    labelText: 'How to show respect (optional)',
                    hintText: 'What can we do to support them?',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.favorite_border),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 20),

                // Submit Button
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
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
                      : const Text('Add Profession'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}