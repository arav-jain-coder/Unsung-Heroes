import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/hero_provider.dart';
import '../../providers/auth_provider.dart';
import '../community/widgets/hero_post_card.dart';

class MyContributionsScreen extends StatelessWidget {
  const MyContributionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = context.watch<AuthProvider>().currentUser;
    // Filter posts by current user ID
    final myPosts = context.watch<HeroProvider>().posts
        .where((post) => post.userId == currentUser?.id)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Contributions',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
      ),
      body: myPosts.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.post_add, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'You haven\'t shared any stories yet.',
                    style: GoogleFonts.openSans(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: myPosts.length,
              itemBuilder: (context, index) {
                return HeroPostCard(
                  post: myPosts[index],
                  currentUserId: currentUser?.id ?? '',
                  currentUserName: currentUser?.name ?? '',
                );
              },
            ),
    );
  }
}