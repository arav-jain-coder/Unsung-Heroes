class ApiEndpoints {
  // Base
  static const String baseUrl = 'https://api.unsungheroes.com';
  static const String apiVersion = '/v1';
  static const String baseApiUrl = '$baseUrl$apiVersion';
  
  // Auth
  static const String login = '$baseApiUrl/auth/login';
  static const String register = '$baseApiUrl/auth/register';
  static const String logout = '$baseApiUrl/auth/logout';
  static const String forgotPassword = '$baseApiUrl/auth/forgot-password';
  static const String resetPassword = '$baseApiUrl/auth/reset-password';
  static const String verifyEmail = '$baseApiUrl/auth/verify-email';
  static const String refreshToken = '$baseApiUrl/auth/refresh-token';
  
  // User
  static const String userProfile = '$baseApiUrl/user/profile';
  static const String updateProfile = '$baseApiUrl/user/update';
  static const String uploadAvatar = '$baseApiUrl/user/avatar';
  static const String userStats = '$baseApiUrl/user/stats';
  static const String userContributions = '$baseApiUrl/user/contributions';
  
  // Professions
  static const String professions = '$baseApiUrl/professions';
  static String professionDetail(String id) => '$baseApiUrl/professions/$id';
  static const String professionCategories = '$baseApiUrl/professions/categories';
  
  // Posts
  static const String posts = '$baseApiUrl/posts';
  static String postDetail(String id) => '$baseApiUrl/posts/$id';
  static const String createPost = '$baseApiUrl/posts/create';
  static String updatePost(String id) => '$baseApiUrl/posts/$id/update';
  static String deletePost(String id) => '$baseApiUrl/posts/$id/delete';
  static String salutePost(String id) => '$baseApiUrl/posts/$id/salute';
  static String unsalutePost(String id) => '$baseApiUrl/posts/$id/unsalute';
  static const String trendingPosts = '$baseApiUrl/posts/trending';
  
  // Comments
  static String postComments(String postId) => '$baseApiUrl/posts/$postId/comments';
  static String addComment(String postId) => '$baseApiUrl/posts/$postId/comments/add';
  static String deleteComment(String commentId) => '$baseApiUrl/comments/$commentId/delete';
  
  // Badges
  static const String badges = '$baseApiUrl/badges';
  static const String userBadges = '$baseApiUrl/user/badges';
  static const String leaderboard = '$baseApiUrl/leaderboard';
  
  // Campaigns
  static const String campaigns = '$baseApiUrl/campaigns';
  static String campaignDetail(String id) => '$baseApiUrl/campaigns/$id';
  static String joinCampaign(String id) => '$baseApiUrl/campaigns/$id/join';
  
  // Resources
  static const String ngos = '$baseApiUrl/resources/ngos';
  static const String helplines = '$baseApiUrl/resources/helplines';
  
  // Notifications
  static const String notifications = '$baseApiUrl/notifications';
  static String markAsRead(String id) => '$baseApiUrl/notifications/$id/read';
  static const String markAllAsRead = '$baseApiUrl/notifications/read-all';
  
  // Analytics
  static const String communityStats = '$baseApiUrl/analytics/community';
  static const String impactStats = '$baseApiUrl/analytics/impact';
  
  // Search
  static const String search = '$baseApiUrl/search';
  static const String searchProfessions = '$baseApiUrl/search/professions';
  static const String searchPosts = '$baseApiUrl/search/posts';
  static const String searchUsers = '$baseApiUrl/search/users';
}