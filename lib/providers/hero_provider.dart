import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/models/profession_info.dart';
import '../data/models/local_hero_post.dart';
import '../data/dummy_data/dummy_professions.dart';
import '../data/dummy_data/dummy_featured_posts.dart';

class HeroProvider extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  // ----------------- STATE -----------------

  // Professions (local/dummy + user-added)
  List<ProfessionInfo> _professions = [];
  List<ProfessionInfo> get professions => _professions;

  // Posts (featured + remote)
  List<LocalHeroPost> _posts = [];
  List<LocalHeroPost> get posts => _posts;

  // Filters
  String _selectedCategory = 'All';
  String get selectedCategory => _selectedCategory;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // Loading & Error
  bool _isLoadingProfessions = false;
  bool get isLoadingProfessions => _isLoadingProfessions;

  bool _isLoadingPosts = false;
  bool get isLoadingPosts => _isLoadingPosts;

  String? _professionsError;
  String? get professionsError => _professionsError;

  String? _postsError;
  String? get postsError => _postsError;

  // ----------------- COMPUTED -----------------

  /// Dynamic categories based on existing professions
  List<String> get categories {
    final set = <String>{};
    for (final p in _professions) {
      final cat = p.category.trim();
      if (cat.isNotEmpty) set.add(cat);
    }
    final list = set.toList()..sort();
    return ['All', ...list];
  }

  List<ProfessionInfo> get filteredProfessions {
    var filtered = _professions;

    if (_selectedCategory != 'All') {
      filtered = filtered
          .where((p) =>
              p.category.toLowerCase() == _selectedCategory.toLowerCase())
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (p) =>
                p.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                p.description
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    return filtered;
  }

  List<LocalHeroPost> get filteredPosts {
    var filtered = _posts;

    if (_selectedCategory != 'All') {
      filtered = filtered
          .where((p) =>
              p.profession.toLowerCase() == _selectedCategory.toLowerCase())
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (p) =>
                p.heroName
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()) ||
                p.profession
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()) ||
                p.story.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    }

    return filtered;
  }

  // Top 5 by salutes
  List<LocalHeroPost> get trendingPosts {
    final sorted = List<LocalHeroPost>.from(_posts);
    sorted.sort((a, b) => b.salutes.compareTo(a.salutes));
    return sorted.take(5).toList();
  }

  // ----------------- INIT -----------------

  HeroProvider() {
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await loadProfessions();
    await loadPosts();
  }

  // ----------------- PROFESSIONS -----------------

  Future<void> loadProfessions() async {
    _isLoadingProfessions = true;
    _professionsError = null;
    notifyListeners();

    try {
      _professions = DummyProfessions.getProfessions();
    } catch (e) {
      debugPrint('Error loading professions: $e');
      _professionsError = e.toString();
    }

    _isLoadingProfessions = false;
    notifyListeners();
  }

  ProfessionInfo? getProfessionById(String id) {
    try {
      return _professions.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  void incrementProfessionView(String professionId) {
    final index = _professions.indexWhere((p) => p.id == professionId);
    if (index != -1) {
      final current = _professions[index];
      _professions[index] = current.copyWith(viewCount: current.viewCount + 1);
      notifyListeners();
    }
  }

  /// Add a new profession to the Knowledge Hub.
  /// Returns true if added, false if title already exists (case-insensitive).
  Future<bool> addProfession({
    required String title,
    String? category,
    required String description,
    String? hardships,
    String? respectTip,
    String? funFact,
    String? dailyRoutine,
    String? impactStat,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return false;

    final exists = _professions.any(
      (p) => p.title.toLowerCase() == trimmedTitle.toLowerCase(),
    );

    if (exists) {
      // Profession already exists
      return false;
    }

    final effectiveCategory =
        (category ?? 'Others').trim().isEmpty ? 'Others' : category!.trim();

    final newProfession = ProfessionInfo(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      title: trimmedTitle,
      category: effectiveCategory,
      description: description.trim(),
      hardships: (hardships ?? '').trim().isEmpty
          ? 'Their hardships are not fully documented yet, but they deserve our empathy.'
          : hardships!.trim(),
      respectTip: (respectTip ?? '').trim().isEmpty
          ? 'Treat them with dignity, listen to their story, and acknowledge their work.'
          : respectTip!.trim(),
      funFact: (funFact ?? '').trim(),
      dailyRoutine: (dailyRoutine ?? '').trim(),
      impactStat: (impactStat ?? '').trim(),
      iconUrl: null,
      tags: const [],
      viewCount: 0,
      createdAt: DateTime.now(),
    );

    _professions = [..._professions, newProfession];
    notifyListeners();
    return true;
  }

  // ----------------- POSTS (SUPABASE + FEATURED) -----------------

  LocalHeroPost? getPostById(String id) {
    try {
      return _posts.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> loadPosts() async {
    _isLoadingPosts = true;
    _postsError = null;
    notifyListeners();

    try {
      // 1. Load posts from Supabase 'posts' table
      final response = await _supabase
          .from('posts')
          .select()
          .order('created_at', ascending: false);

      final List<LocalHeroPost> remotePosts = (response as List).map((data) {
        return LocalHeroPost(
          id: data['id'].toString(),
          userId: data['user_id'] ?? 'unknown',
          userName: data['user_name'] ?? 'Anonymous',
          userAvatarUrl: null,
          heroName: data['hero_name'] ?? '',
          profession: data['profession'] ?? '',
          story: data['story'] ?? '',
          imageUrl: data['image_url'] ?? '',
          salutes: data['salutes'] ?? 0,
          salutedByUsers: const [],
          commentsCount: 0,
          createdAt: DateTime.parse(data['created_at']),
        );
      }).toList();

      // 2. Local featured posts (always visible at top)
      final featured = DummyFeaturedPosts.getPosts();

      if (remotePosts.isEmpty) {
        _posts = featured;
      } else {
        _posts = [...featured, ...remotePosts];
      }
    } catch (e) {
      debugPrint('Error loading posts: $e');
      _postsError = e.toString();
      // Fallback: at least show the featured heroes
      _posts = DummyFeaturedPosts.getPosts();
    }

    _isLoadingPosts = false;
    notifyListeners();
  }

  // Add new hero post (image upload + DB insert)
  Future<bool> addHeroPost({
    required String userId,
    required String userName,
    String? userAvatarUrl,
    required String heroName,
    required String profession,
    required String story,
    required String imageUrl, // Local path from ImagePicker
  }) async {
    try {
      // 1. Upload image to Supabase Storage
      final file = File(imageUrl);
      final fileExt = file.path.split('.').last;
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.$fileExt';
      final filePath = '$userId/$fileName';

      await _supabase.storage.from('hero-images').upload(
            filePath,
            file,
            fileOptions: const FileOptions(contentType: 'image/jpeg'),
          );

      // 2. Get public URL
      final publicImageUrl =
          _supabase.storage.from('hero-images').getPublicUrl(filePath);

      // 3. Insert row into 'posts'
      await _supabase.from('posts').insert({
        'user_id': userId,
        'user_name': userName,
        'hero_name': heroName,
        'profession': profession,
        'story': story,
        'image_url': publicImageUrl,
        'salutes': 0,
      });

      // 4. Reload posts
      await loadPosts();
      return true;
    } catch (e) {
      debugPrint('Error adding hero post: $e');
      return false;
    }
  }

  // Delete a real (non-featured) post if owned
  Future<bool> deletePost(String postId) async {
    try {
      // Remove locally
      _posts.removeWhere((p) => p.id == postId);
      notifyListeners();

      // Try to delete from Supabase if numeric ID
      final int? numericId = int.tryParse(postId);
      if (numericId != null) {
        await _supabase.from('posts').delete().eq('id', numericId);
      }

      return true;
    } catch (e) {
      debugPrint('Error deleting post: $e');
      return false;
    }
  }

  // Toggle respect: like/unlike with proper counting
  Future<void> toggleSalute(
    String postId,
    String userId,
    String userName,
  ) async {
    try {
      final index = _posts.indexWhere((p) => p.id == postId);
      if (index == -1) return;

      final post = _posts[index];
      final alreadySaluted = post.isSalutedBy(userId);

      int newSalutes;
      List<String> newSalutedBy = List<String>.from(post.salutedByUsers);

      if (alreadySaluted) {
        // Remove respect
        newSalutes = post.salutes > 0 ? post.salutes - 1 : 0;
        newSalutedBy.remove(userId);
      } else {
        // Give respect
        newSalutes = post.salutes + 1;
        newSalutedBy.add(userId);
      }

      final updatedPost = post.copyWith(
        salutes: newSalutes,
        salutedByUsers: newSalutedBy,
      );

      _posts[index] = updatedPost;
      notifyListeners();

      // Update Supabase for real posts (numeric ID)
      final int? numericId = int.tryParse(postId);
      if (numericId != null) {
        await _supabase
            .from('posts')
            .update({'salutes': newSalutes}).eq('id', numericId);
      }
    } catch (e) {
      debugPrint('Error updating salute: $e');
    }
  }

  // Comment count helpers
  void incrementCommentCount(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final current = _posts[index];
      _posts[index] =
          current.copyWith(commentsCount: current.commentsCount + 1);
      notifyListeners();
    }
  }

  void decrementCommentCount(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final current = _posts[index];
      if (current.commentsCount > 0) {
        _posts[index] =
            current.copyWith(commentsCount: current.commentsCount - 1);
        notifyListeners();
      }
    }
  }

  // ----------------- FILTERS -----------------

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  // ----------------- REFRESH -----------------

  Future<void> refresh() async {
    await Future.wait([
      loadProfessions(),
      loadPosts(),
    ]);
  }
}