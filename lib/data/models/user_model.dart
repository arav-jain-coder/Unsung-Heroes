import '../../core/enums/user_role.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final String? bio;
  final UserRole role;
  final int postsCount;
  final int salutesGiven;
  final int salutesReceived;
  final List<String> badgeIds;
  final DateTime createdAt;
  final DateTime? lastLoginAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.bio,
    this.role = UserRole.user,
    this.postsCount = 0,
    this.salutesGiven = 0,
    this.salutesReceived = 0,
    this.badgeIds = const [],
    required this.createdAt,
    this.lastLoginAt,
  });

  // CopyWith method
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? bio,
    UserRole? role,
    int? postsCount,
    int? salutesGiven,
    int? salutesReceived,
    List<String>? badgeIds,
    DateTime? createdAt,
    DateTime? lastLoginAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      role: role ?? this.role,
      postsCount: postsCount ?? this.postsCount,
      salutesGiven: salutesGiven ?? this.salutesGiven,
      salutesReceived: salutesReceived ?? this.salutesReceived,
      badgeIds: badgeIds ?? this.badgeIds,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    );
  }

  // From JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      bio: json['bio'] as String?,
      role: UserRoleExtension.fromString(json['role'] as String? ?? 'user'),
      postsCount: json['postsCount'] as int? ?? 0,
      salutesGiven: json['salutesGiven'] as int? ?? 0,
      salutesReceived: json['salutesReceived'] as int? ?? 0,
      badgeIds: (json['badgeIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLoginAt: json['lastLoginAt'] != null
          ? DateTime.parse(json['lastLoginAt'] as String)
          : null,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatarUrl': avatarUrl,
      'bio': bio,
      'role': role.value,
      'postsCount': postsCount,
      'salutesGiven': salutesGiven,
      'salutesReceived': salutesReceived,
      'badgeIds': badgeIds,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt?.toIso8601String(),
    };
  }

  @override
  String toString() => 'UserModel(id: $id, name: $name, email: $email)';
}