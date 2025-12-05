import 'package:flutter/foundation.dart';
import '../data/models/comment_model.dart';
import '../data/repositories/community_repository.dart';
import '../services/analytics_service.dart';
import '../services/notification_service.dart';

class CommunityProvider extends ChangeNotifier {
  final CommunityRepository _communityRepository = CommunityRepository();
  final AnalyticsService _analyticsService = AnalyticsService();
  final NotificationService _notificationService = NotificationService();

  final Map<String, List<CommentModel>> _postComments = {};
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // Get comments for a post
  List<CommentModel> getCommentsForPost(String postId) {
    return _postComments[postId] ?? [];
  }

  // Load comments for a post
  Future<void> loadComments(String postId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final comments = await _communityRepository.getComments(postId);
      _postComments[postId] = comments;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load comments: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add comment
  Future<bool> addComment({
    required String postId,
    required String userId,
    required String userName,
    String? userAvatarUrl,
    required String comment,
    required String postOwnerId,
    required String heroName,
  }) async {
    try {
      final newComment = CommentModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        postId: postId,
        userId: userId,
        userName: userName,
        userAvatarUrl: userAvatarUrl,
        comment: comment,
        createdAt: DateTime.now(),
      );

      await _communityRepository.addComment(newComment);

      if (_postComments[postId] == null) {
        _postComments[postId] = [];
      }
      _postComments[postId]!.insert(0, newComment);

      // Log analytics
      await _analyticsService.logCommentAdded(postId: postId);

      // Send notification to post owner (if not self)
      if (postOwnerId != userId) {
        await _notificationService.showCommentNotification(
          userName: userName,
          heroName: heroName,
        );
      }

      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error adding comment: $e');
      _error = 'Failed to add comment';
      notifyListeners();
      return false;
    }
  }

  // Delete comment
  Future<bool> deleteComment(String commentId, String postId) async {
    try {
      await _communityRepository.deleteComment(commentId, postId);
      
      _postComments[postId]?.removeWhere((c) => c.id == commentId);
      
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error deleting comment: $e');
      _error = 'Failed to delete comment';
      notifyListeners();
      return false;
    }
  }

  // Update comment
  Future<bool> updateComment({
    required String commentId,
    required String postId,
    required String newComment,
  }) async {
    try {
      final comments = _postComments[postId];
      if (comments == null) return false;

      final index = comments.indexWhere((c) => c.id == commentId);
      if (index == -1) return false;

      final updatedComment = comments[index].copyWith(
        comment: newComment,
        updatedAt: DateTime.now(),
        isEdited: true,
      );

      await _communityRepository.updateComment(updatedComment);
      _postComments[postId]![index] = updatedComment;

      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error updating comment: $e');
      _error = 'Failed to update comment';
      notifyListeners();
      return false;
    }
  }

  // Get comment count for post
  Future<int> getCommentCount(String postId) async {
    try {
      return await _communityRepository.getCommentCount(postId);
    } catch (e) {
      debugPrint('Error getting comment count: $e');
      return 0;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Refresh comments for a post
  Future<void> refreshComments(String postId) async {
    await loadComments(postId);
  }
}