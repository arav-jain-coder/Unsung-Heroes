import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/hero_provider.dart';
import '../../providers/auth_provider.dart';
import '../../core/constants/app_strings.dart';
import 'widgets/hero_post_card.dart';
import 'widgets/add_hero_sheet.dart';
import 'widgets/trending_heroes.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  @override
  Widget build(BuildContext context) {
    final currentUser = context.watch<AuthProvider>().currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.community,
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Navigate to notifications
            },
          ),
        ],
      ),
      body: Consumer<HeroProvider>(
        builder: (context, provider, child) {
          if (provider.isLoadingPosts) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.postsError != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(provider.postsError!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadPosts(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final posts = provider.posts;

          if (posts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.people_outline, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'No hero stories yet',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Be the first to share a story!',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.loadPosts(),
            child: CustomScrollView(
              slivers: [
                // Trending Section
                SliverToBoxAdapter(
                  child: TrendingHeroes(posts: provider.trendingPosts),
                ),

                // Posts List
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return HeroPostCard(
                          post: posts[index],
                          currentUserId: currentUser?.id ?? '',
                          currentUserName: currentUser?.name ?? 'Anonymous',
                        );
                      },
                      childCount: posts.length,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddHeroSheet(context);
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Hero'),
      ),
    );
  }

  void _showAddHeroSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const AddHeroSheet(),
    );
  }
}