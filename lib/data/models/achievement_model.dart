class AchievementModel {
  final String id;
  final String title;
  final String description;
  final String iconUrl;
  final int points;
  final DateTime unlockedAt;
  final bool isUnlocked;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconUrl,
    required this.points,
    required this.unlockedAt,
    this.isUnlocked = false,
  });

  // CopyWith method
  AchievementModel copyWith({
    String? id,
    String? title,
    String? description,
    String? iconUrl,
    int? points,
    DateTime? unlockedAt,
    bool? isUnlocked,
  }) {
    return AchievementModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconUrl: iconUrl ?? this.iconUrl,
      points: points ?? this.points,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }

  // From JSON
  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      iconUrl: json['iconUrl'] as String,
      points: json['points'] as int,
      unlockedAt: DateTime.parse(json['unlockedAt'] as String),
      isUnlocked: json['isUnlocked'] as bool? ?? false,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iconUrl': iconUrl,
      'points': points,
      'unlockedAt': unlockedAt.toIso8601String(),
      'isUnlocked': isUnlocked,
    };
  }

  @override
  String toString() =>
      'AchievementModel(id: $id, title: $title, points: $points)';
}