import '../models/local_hero_post.dart';

class HeroRepository {
  // Singleton pattern
  static final HeroRepository _instance = HeroRepository._internal();
  factory HeroRepository() => _instance;
  HeroRepository._internal();

  final List<LocalHeroPost> _posts = [];

  // Get all posts
  Future<List<LocalHeroPost>> getPosts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_posts);
  }

  // Get post by ID
  Future<LocalHeroPost?> getPostById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _posts.firstWhere((post) => post.id == id);
    } catch (e) {
      return null;
    }
  }

  // Create post
  Future<LocalHeroPost> createPost(LocalHeroPost post) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _posts.insert(0, post); // Add to beginning
    return post;
  }

  // Update post
  Future<LocalHeroPost> updatePost(LocalHeroPost post) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _posts.indexWhere((p) => p.id == post.id);
    if (index != -1) {
      _posts[index] = post;
      return post;
    } else {
      throw Exception('Post not found');
    }
  }

  // Delete post
  Future<void> deletePost(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _posts.removeWhere((post) => post.id == id);
  }

  // Toggle salute
  Future<LocalHeroPost> toggleSalute(String postId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final post = _posts.firstWhere((p) => p.id == postId);
    final isSaluted = post.salutedByUsers.contains(userId);
    
    final updatedSalutedBy = List<String>.from(post.salutedByUsers);
    final updatedSalutes = isSaluted ? post.salutes - 1 : post.salutes + 1;
    
    if (isSaluted) {
      updatedSalutedBy.remove(userId);
    } else {
      updatedSalutedBy.add(userId);
    }
    
    final updatedPost = post.copyWith(
      salutes: updatedSalutes,
      salutedByUsers: updatedSalutedBy,
    );
    
    return updatePost(updatedPost);
  }

  // Get trending posts
  Future<List<LocalHeroPost>> getTrendingPosts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final sorted = List<LocalHeroPost>.from(_posts);
    sorted.sort((a, b) => b.salutes.compareTo(a.salutes));
    return sorted.take(10).toList();
  }

  // Search posts
  Future<List<LocalHeroPost>> searchPosts(String query) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _posts
        .where((post) =>
            post.heroName.toLowerCase().contains(query.toLowerCase()) ||
            post.profession.toLowerCase().contains(query.toLowerCase()) ||
            post.story.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  // Add dummy post (for testing)
  void addDummyPost(LocalHeroPost post) {
    _posts.add(post);
  }
}