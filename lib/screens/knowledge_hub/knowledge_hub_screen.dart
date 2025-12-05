import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../providers/hero_provider.dart';
import '../../core/constants/app_strings.dart';
import 'widgets/profession_card.dart';
import 'widgets/category_filter.dart';
import 'widgets/search_bar.dart' as custom;
import 'widgets/add_profession_sheet.dart';

class KnowledgeHubScreen extends StatefulWidget {
  const KnowledgeHubScreen({super.key});

  @override
  State<KnowledgeHubScreen> createState() => _KnowledgeHubScreenState();
}

class _KnowledgeHubScreenState extends State<KnowledgeHubScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openAddProfessionSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const AddProfessionSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final heroProvider = context.watch<HeroProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.knowledgeHub,
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Profession',
            onPressed: _openAddProfessionSheet,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: custom.SearchBar(
              controller: _searchController,
              onChanged: (query) {
                context.read<HeroProvider>().setSearchQuery(query);
              },
              onClear: () {
                _searchController.clear();
                context.read<HeroProvider>().clearSearch();
              },
            ),
          ),

          // Category Filter (DYNAMIC)
          CategoryFilter(
            categories: heroProvider.categories,
            selectedCategory: heroProvider.selectedCategory,
            onCategorySelected: (category) {
              context.read<HeroProvider>().setCategory(category);
            },
          ),

          // Professions List
          Expanded(
            child: Consumer<HeroProvider>(
              builder: (context, provider, child) {
                if (provider.isLoadingProfessions) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.professionsError != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline,
                            size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        Text(provider.professionsError!),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => provider.loadProfessions(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                final professions = provider.filteredProfessions;

                if (professions.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.search_off,
                            size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        Text(
                          'No professions found',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tap the + button above to add a new profession.',
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () => provider.loadProfessions(),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: professions.length,
                    itemBuilder: (context, index) {
                      return ProfessionCard(profession: professions[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}