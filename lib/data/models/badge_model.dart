import '../../core/enums/badge_type.dart';

class BadgeModel {
  final String id;
  final BadgeType type;
  final String name;
  final String description;
  final String iconUrl;
  final int requiredPoints;
  final DateTime? earnedAt;
  final bool isEarned;

  BadgeModel({
    required this.id,
    required this.type,
    required this.name,
    required this.description,
    required this.iconUrl,
    required this.requiredPoints,
    this.earnedAt,
    this.isEarned = false,
  });

  // CopyWith method
  BadgeModel copyWith({
    String? id,
    BadgeType? type,
    String? name,
    String? description,
    String? iconUrl,
    int? requiredPoints,
    DateTime? earnedAt,
    bool? isEarned,
  }) {
    return BadgeModel(
      id: id ?? this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      description: description ?? this.description,
      iconUrl: iconUrl ?? this.iconUrl,
      requiredPoints: requiredPoints ?? this.requiredPoints,
      earnedAt: earnedAt ?? this.earnedAt,
      isEarned: isEarned ?? this.isEarned,
    );
  }

  // From JSON
  factory BadgeModel.fromJson(Map<String, dynamic> json) {
    return BadgeModel(
      id: json['id'] as String,
      type: BadgeTypeExtension.fromString(json['type'] as String),
      name: json['name'] as String,
      description: json['description'] as String,
      iconUrl: json['iconUrl'] as String,
      requiredPoints: json['requiredPoints'] as int,
      earnedAt: json['earnedAt'] != null
          ? DateTime.parse(json['earnedAt'] as String)
          : null,
      isEarned: json['isEarned'] as bool? ?? false,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.value,
      'name': name,
      'description': description,
      'iconUrl': iconUrl,
      'requiredPoints': requiredPoints,
      'earnedAt': earnedAt?.toIso8601String(),
      'isEarned': isEarned,
    };
  }

  @override
  String toString() => 'BadgeModel(id: $id, name: $name, type: ${type.name})';
}