import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../data/models/local_hero_post.dart';
import '../../providers/auth_provider.dart';
import '../../providers/community_provider.dart';
import '../../providers/hero_provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import 'widgets/salute_button.dart';
import 'widgets/comment_section.dart';

Color? _getBorderColorForSalutes(int salutes) {
  if (salutes >= 200) {
    return const Color(0xFFFFC107); // Legendary
  } else if (salutes >= 100) {
    return const Color(0xFFFFD700); // Gold
  } else if (salutes >= 50) {
    return const Color(0xFFB0BEC5); // Silver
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

class PostDetailScreen extends StatefulWidget {
  final LocalHeroPost post;

  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final TextEditingController _commentController = TextEditingController();

  bool get _isFeatured => widget.post.id.startsWith('featured_');

  @override
  void initState() {
    super.initState();
    // Load comments for this post
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CommunityProvider>().loadComments(widget.post.id);
    });
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = context.watch<AuthProvider>().currentUser;
    final isOwner =
        currentUser != null && currentUser.id == widget.post.userId && !_isFeatured;

    final borderColor = _getBorderColorForSalutes(widget.post.salutes);
    final badgeName = _getBadgeNameForSalutes(widget.post.salutes);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hero Story',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Add share
            },
          ),
          if (isOwner)
            PopupMenuButton<String>(
              onSelected: (value) async {
                if (value == 'delete') {
                  final success = await context
                      .read<HeroProvider>()
                      .deletePost(widget.post.id);
                  if (!mounted) return;
                  if (success) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Post deleted.'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Could not delete post.'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                }
              },
              itemBuilder: (ctx) => const [
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline, color: Colors.redAccent),
                      SizedBox(width: 8),
                      Text('Delete Post'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          border: borderColor != null
              ? Border(
                  top: BorderSide(color: borderColor, width: 2),
                )
              : null,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Post Image
                    if (widget.post.imageUrl.isNotEmpty)
                      Image.network(
                        widget.post.imageUrl,
                        width: double.infinity,
                        height: 260,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 260,
                          color: Colors.grey[300],
                          child: const Icon(
                            Icons.broken_image,
                            size: 48,
                            color: Colors.grey,
                          ),
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // User info
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundImage: widget.post.userAvatarUrl != null
                                    ? NetworkImage(widget.post.userAvatarUrl!)
                                    : null,
                                child: widget.post.userAvatarUrl == null
                                    ? Text(widget.post.userName.isNotEmpty
                                        ? widget.post.userName[0]
                                        : '?')
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.post.userName,
                                      style: GoogleFonts.openSans(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      DateFormatter.formatRelativeTime(
                                          widget.post.createdAt),
                                      style: GoogleFonts.openSans(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Badge Chip
                          if (badgeName != null) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: borderColor!
                                    .withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                badgeName,
                                style: GoogleFonts.openSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: borderColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],

                          // Hero name & profession
                          Text(
                            widget.post.heroName,
                            style: GoogleFonts.lora(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.primaryTeal
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.post.profession,
                              style: GoogleFonts.openSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryTeal,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Full story
                          Text(
                            widget.post.story,
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              height: 1.6,
                              color: Colors.grey[800],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Actions row
                          Row(
                            children: [
                              SaluteButton(
                                post: widget.post,
                                currentUserId: currentUser?.id ?? '',
                                currentUserName: currentUser?.name ?? 'Anonymous',
                              ),
                              const SizedBox(width: 16),
                              Icon(Icons.comment_outlined,
                                  color: Colors.grey[600]),
                              const SizedBox(width: 4),
                              Text(
                                '${widget.post.commentsCount}',
                                style: GoogleFonts.openSans(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Divider(),

                          // Comments section
                          CommentSection(
                            postId: widget.post.id,
                            postOwnerId: widget.post.userId,
                            heroName: widget.post.heroName,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Comment input (only if logged in)
            if (currentUser != null)
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage: currentUser.avatarUrl != null
                            ? NetworkImage(currentUser.avatarUrl!)
                            : null,
                        child: currentUser.avatarUrl == null
                            ? Text(currentUser.name.isNotEmpty
                                ? currentUser.name[0]
                                : '?')
                            : null,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          decoration: InputDecoration(
                            hintText: 'Add a comment...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.grey[100],
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.send,
                            color: AppColors.primaryTeal),
                        onPressed: () => _addComment(currentUser),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _addComment(currentUser) async {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    final success = await context.read<CommunityProvider>().addComment(
          postId: widget.post.id,
          userId: currentUser.id,
          userName: currentUser.name,
          userAvatarUrl: currentUser.avatarUrl,
          comment: text,
          postOwnerId: widget.post.userId,
          heroName: widget.post.heroName,
        );

    if (!mounted) return;

    if (success) {
      _commentController.clear();
      context.read<HeroProvider>().incrementCommentCount(widget.post.id);
    }
  }
}