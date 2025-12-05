import '../models/comment_model.dart';

class CommunityRepository {
  // Singleton pattern
  static final CommunityRepository _instance = CommunityRepository._internal();
  factory CommunityRepository() => _instance;
  CommunityRepository._internal();

  final Map<String, List<CommentModel>> _postComments = {};

  // Get comments for a post
  Future<List<CommentModel>> getComments(String postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _postComments[postId] ?? [];
  }

  // Add comment
  Future<CommentModel> addComment(CommentModel comment) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    if (_postComments[comment.postId] == null) {
      _postComments[comment.postId] = [];
    }
    
    _postComments[comment.postId]!.insert(0, comment);
    return comment;
  }

  // Delete comment
  Future<void> deleteComment(String commentId, String postId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _postComments[postId]?.removeWhere((c) => c.id == commentId);
  }

  // Update comment
  Future<CommentModel> updateComment(CommentModel comment) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final comments = _postComments[comment.postId];
    if (comments != null) {
      final index = comments.indexWhere((c) => c.id == comment.id);
      if (index != -1) {
        comments[index] = comment;
        return comment;
      }
    }
    
    throw Exception('Comment not found');
  }

  // Get comment count for post
  Future<int> getCommentCount(String postId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _postComments[postId]?.length ?? 0;
  }
}