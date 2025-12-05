class CampaignModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String? bannerUrl;
  final DateTime startDate;
  final DateTime endDate;
  final int participantsCount;
  final int targetParticipants;
  final bool isActive;
  final List<String> tags;
  final DateTime createdAt;

  CampaignModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.bannerUrl,
    required this.startDate,
    required this.endDate,
    this.participantsCount = 0,
    required this.targetParticipants,
    this.isActive = true,
    this.tags = const [],
    required this.createdAt,
  });

  // Calculate progress percentage
  double get progressPercentage {
    if (targetParticipants == 0) return 0;
    return (participantsCount / targetParticipants).clamp(0.0, 1.0);
  }

  // Check if campaign is ongoing
  bool get isOngoing {
    final now = DateTime.now();
    return isActive && now.isAfter(startDate) && now.isBefore(endDate);
  }

  // Check if campaign is upcoming
  bool get isUpcoming {
    return isActive && DateTime.now().isBefore(startDate);
  }

  // Check if campaign is ended
  bool get isEnded {
    return !isActive || DateTime.now().isAfter(endDate);
  }

  // CopyWith method
  CampaignModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    String? bannerUrl,
    DateTime? startDate,
    DateTime? endDate,
    int? participantsCount,
    int? targetParticipants,
    bool? isActive,
    List<String>? tags,
    DateTime? createdAt,
  }) {
    return CampaignModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      participantsCount: participantsCount ?? this.participantsCount,
      targetParticipants: targetParticipants ?? this.targetParticipants,
      isActive: isActive ?? this.isActive,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // From JSON
  factory CampaignModel.fromJson(Map<String, dynamic> json) {
    return CampaignModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      bannerUrl: json['bannerUrl'] as String?,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      participantsCount: json['participantsCount'] as int? ?? 0,
      targetParticipants: json['targetParticipants'] as int,
      isActive: json['isActive'] as bool? ?? true,
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'bannerUrl': bannerUrl,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'participantsCount': participantsCount,
      'targetParticipants': targetParticipants,
      'isActive': isActive,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  @override
  String toString() => 'CampaignModel(id: $id, title: $title)';
}