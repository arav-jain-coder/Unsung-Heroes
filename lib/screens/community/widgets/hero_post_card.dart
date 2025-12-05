import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../data/models/local_hero_post.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../providers/hero_provider.dart';
import '../post_detail_screen.dart';
import 'salute_button.dart';

Color? _getBorderColorForSalutes(int salutes) {
  if (salutes >= 200) {
    // Legendary
    return const Color(0xFFFFC107); // Deep amber/gold
  } else if (salutes >= 100) {
    // Gold
    return const Color(0xFFFFD700);
  } else if (salutes >= 50) {
    // Silver
    return const Color(0xFFB0BEC5);
  }
  return null;
}

String? _getBadgeNameForSalutes(int salutes) {
  if (salutes >= 200) {
    return 'Legend of Humanity';
  } else if (salutes >= 100) {
    return 'Beacon of Respect';
  } else if (salutes >= 50) {
    return 'Community Star';
  }
  return null;
}

class HeroPostCard extends StatelessWidget {
  final LocalHeroPost post;
  final String currentUserId;
  final String currentUserName;

  const HeroPostCard({
    super.key,
    required this.post,
    required this.currentUserId,
    required this.currentUserName,
  });

  bool get _isFeatured => post.id.startsWith('featured_');

  @override
  Widget build(BuildContext context) {
    final borderColor = _getBorderColorForSalutes(post.salutes);
    final badgeName = _getBadgeNameForSalutes(post.salutes);
    final isOwner = post.userId == currentUserId && !_isFeatured;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: borderColor != null
            ? BorderSide(color: borderColor, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostDetailScreen(post: post),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row with user info & menu
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: post.userAvatarUrl != null
                        ? NetworkImage(post.userAvatarUrl!)
                        : null,
                    child: post.userAvatarUrl == null
                        ? Text(post.userName.isNotEmpty
                            ? post.userName[0]
                            : '?')
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.userName,
                          style: GoogleFonts.openSans(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          DateFormatter.formatRelativeTime(post.createdAt),
                          style: GoogleFonts.openSans(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isOwner)
                    IconButton(
                      icon: const Icon(Icons.more_vert, size: 20),
                      onPressed: () => _showPostOptions(context),
                    ),
                ],
              ),
            ),

            // Image
            if (post.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(0),
                  bottom: Radius.zero,
                ),
                child: Image.network(
                  post.imageUrl,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 220,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.broken_image,
                      size: 48,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),

            // Content
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge chip if any
                  if (badgeName != null) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: borderColor!.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          badgeName,
                          style: GoogleFonts.openSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: borderColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],

                  // Hero Name & Profession
                  Text(
                    post.heroName,
                    style: GoogleFonts.lora(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryTeal.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      post.profession,
                      style: GoogleFonts.openSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryTeal,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Story excerpt
                  Text(
                    post.story,
                    style: GoogleFonts.openSans(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.grey[800],
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),

                  // Actions Row
                  Row(
                    children: [
                      // Salute Button
                      SaluteButton(
                        post: post,
                        currentUserId: currentUserId,
                        currentUserName: currentUserName,
                      ),
                      const SizedBox(width: 20),

                      // Comments
                      Row(
                        children: [
                          Icon(Icons.comment_outlined,
                              size: 22, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            '${post.commentsCount}',
                            style: GoogleFonts.openSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),

                      // Share icon placeholder
                      IconButton(
                        icon: Icon(
                          Icons.share_outlined,
                          size: 22,
                          color: Colors.grey[600],
                        ),
                        onPressed: () {
                          // TODO: Implement sharing
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPostOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Wrap(
              children: [
                ListTile(
                  leading:
                      const Icon(Icons.delete_outline, color: Colors.redAccent),
                  title: const Text('Delete Post'),
                  onTap: () async {
                    Navigator.pop(ctx); // close sheet
                    final success = await ctx
                        .read<HeroProvider>()
                        .deletePost(post.id);

                    if (!ctx.mounted) return;

                    ScaffoldMessenger.of(ctx).showSnackBar(
                      SnackBar(
                        content: Text(success
                            ? 'Post deleted.'
                            : 'Could not delete post.'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.close),
                  title: const Text('Cancel'),
                  onTap: () => Navigator.pop(ctx),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}