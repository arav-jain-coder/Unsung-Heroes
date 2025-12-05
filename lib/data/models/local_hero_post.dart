import '../../core/enums/post_status.dart';

class LocalHeroPost {
  final String id;
  final String userId;
  final String userName;
  final String? userAvatarUrl;
  final String heroName;
  final String profession;
  final String story;
  final String imageUrl;
  final int salutes;
  final List<String> salutedByUsers;
  final int commentsCount;
  final PostStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  LocalHeroPost({
    required this.id,
    required this.userId,
    required this.userName,
    this.userAvatarUrl,
    required this.heroName,
    required this.profession,
    required this.story,
    required this.imageUrl,
    this.salutes = 0,
    this.salutedByUsers = const [],
    this.commentsCount = 0,
    this.status = PostStatus.approved,
    required this.createdAt,
    this.updatedAt,
  });

  // Check if current user has saluted
  bool isSalutedBy(String userId) {
    return salutedByUsers.contains(userId);
  }

  // CopyWith method
  LocalHeroPost copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userAvatarUrl,
    String? heroName,
    String? profession,
    String? story,
    String? imageUrl,
    int? salutes,
    List<String>? salutedByUsers,
    int? commentsCount,
    PostStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LocalHeroPost(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatarUrl: userAvatarUrl ?? this.userAvatarUrl,
      heroName: heroName ?? this.heroName,
      profession: profession ?? this.profession,
      story: story ?? this.story,
      imageUrl: imageUrl ?? this.imageUrl,
      salutes: salutes ?? this.salutes,
      salutedByUsers: salutedByUsers ?? this.salutedByUsers,
      commentsCount: commentsCount ?? this.commentsCount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // From JSON
  factory LocalHeroPost.fromJson(Map<String, dynamic> json) {
    return LocalHeroPost(
      id: json['id'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userAvatarUrl: json['userAvatarUrl'] as String?,
      heroName: json['heroName'] as String,
      profession: json['profession'] as String,
      story: json['story'] as String,
      imageUrl: json['imageUrl'] as String,
      salutes: json['salutes'] as int? ?? 0,
      salutedByUsers: (json['salutedByUsers'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      commentsCount: json['commentsCount'] as int? ?? 0,
      status: PostStatusExtension.fromString(
          json['status'] as String? ?? 'approved'),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userAvatarUrl': userAvatarUrl,
      'heroName': heroName,
      'profession': profession,
      'story': story,
      'imageUrl': imageUrl,
      'salutes': salutes,
      'salutedByUsers': salutedByUsers,
      'commentsCount': commentsCount,
      'status': status.value,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  @override
  String toString() =>
      'LocalHeroPost(id: $id, heroName: $heroName, profession: $profession)';
}