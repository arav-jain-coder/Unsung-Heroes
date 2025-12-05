class ProfessionInfo {
  final String id;
  final String title;
  final String category;
  final String description;
  final String hardships;
  final String respectTip;
  final String funFact; // NEW
  final String dailyRoutine; // NEW
  final String impactStat; // NEW
  final String? iconUrl;
  final List<String> tags;
  final int viewCount;
  final DateTime createdAt;

  ProfessionInfo({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.hardships,
    required this.respectTip,
    this.funFact = '', // Default empty
    this.dailyRoutine = '', // Default empty
    this.impactStat = '', // Default empty
    this.iconUrl,
    this.tags = const [],
    this.viewCount = 0,
    required this.createdAt,
  });

  // CopyWith method updated
  ProfessionInfo copyWith({
    String? id,
    String? title,
    String? category,
    String? description,
    String? hardships,
    String? respectTip,
    String? funFact,
    String? dailyRoutine,
    String? impactStat,
    String? iconUrl,
    List<String>? tags,
    int? viewCount,
    DateTime? createdAt,
  }) {
    return ProfessionInfo(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      hardships: hardships ?? this.hardships,
      respectTip: respectTip ?? this.respectTip,
      funFact: funFact ?? this.funFact,
      dailyRoutine: dailyRoutine ?? this.dailyRoutine,
      impactStat: impactStat ?? this.impactStat,
      iconUrl: iconUrl ?? this.iconUrl,
      tags: tags ?? this.tags,
      viewCount: viewCount ?? this.viewCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
  
  // Ensure fromJson/toJson handles the new fields if you use API later
  // (Skipping full JSON update here to keep it simple for local data)
}