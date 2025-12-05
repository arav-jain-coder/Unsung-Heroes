import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/community_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../core/utils/date_formatter.dart';

class CommentSection extends StatelessWidget {
  final String postId;
  final String postOwnerId;
  final String heroName;

  const CommentSection({
    super.key,
    required this.postId,
    required this.postOwnerId,
    required this.heroName,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CommunityProvider>(
      builder: (context, provider, child) {
        final comments = provider.getCommentsForPost(postId);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Comments Header
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'Comments (${comments.length})',
                style: GoogleFonts.lora(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Comments List
            if (comments.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Icon(Icons.comment_outlined, size: 48, color: Colors.grey[400]),
                      const SizedBox(height: 8),
                      Text(
                        'No comments yet',
                        style: GoogleFonts.openSans(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Be the first to comment!',
                        style: GoogleFonts.openSans(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: comments.length,
                itemBuilder: (context, index) {
                  final comment = comments[index];
                  final currentUser = context.read<AuthProvider>().currentUser;
                  final isOwnComment = comment.userId == currentUser?.id;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Avatar
                        CircleAvatar(
                          radius: 18,
                          backgroundImage: comment.userAvatarUrl != null
                              ? NetworkImage(comment.userAvatarUrl!)
                              : null,
                          child: comment.userAvatarUrl == null
                              ? Text(comment.userName[0])
                              : null,
                        ),
                        const SizedBox(width: 12),

                        // Comment Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // User name and time
                              Row(
                                children: [
                                  Text(
                                    comment.userName,
                                    style: GoogleFonts.openSans(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    DateFormatter.formatRelativeTime(
                                        comment.createdAt),
                                    style: GoogleFonts.openSans(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  if (comment.isEdited) ...[
                                    const SizedBox(width: 4),
                                    Text(
                                      '(edited)',
                                      style: GoogleFonts.openSans(
                                        fontSize: 11,
                                        color: Colors.grey[500],
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 4),

                              // Comment text
                              Text(
                                comment.comment,
                                style: GoogleFonts.openSans(
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Options menu
                        if (isOwnComment)
                          PopupMenuButton(
                            icon: Icon(Icons.more_vert, size: 18, color: Colors.grey[600]),
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    Icon(Icons.delete, size: 18, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text('Delete'),
                                  ],
                                ),
                              ),
                            ],
                            onSelected: (value) async {
                              if (value == 'delete') {
                                await provider.deleteComment(comment.id, postId);
                              }
                            },
                          ),
                      ],
                    ),
                  );
                },
              ),
          ],
        );
      },
    );
  }
}