enum ResourceType {
  ngo,
  helpline,
  article,
  video,
  document,
}

class ResourceModel {
  final String id;
  final ResourceType type;
  final String title;
  final String description;
  final String? imageUrl;
  final String? contactNumber;
  final String? email;
  final String? website;
  final String? address;
  final List<String> categories;
  final bool isVerified;
  final DateTime createdAt;

  ResourceModel({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    this.imageUrl,
    this.contactNumber,
    this.email,
    this.website,
    this.address,
    this.categories = const [],
    this.isVerified = false,
    required this.createdAt,
  });

  // CopyWith method
  ResourceModel copyWith({
    String? id,
    ResourceType? type,
    String? title,
    String? description,
    String? imageUrl,
    String? contactNumber,
    String? email,
    String? website,
    String? address,
    List<String>? categories,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return ResourceModel(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      contactNumber: contactNumber ?? this.contactNumber,
      email: email ?? this.email,
      website: website ?? this.website,
      address: address ?? this.address,
      categories: categories ?? this.categories,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // From JSON
  factory ResourceModel.fromJson(Map<String, dynamic> json) {
    return ResourceModel(
      id: json['id'] as String,
      type: _typeFromString(json['type'] as String),
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String?,
      contactNumber: json['contactNumber'] as String?,
      email: json['email'] as String?,
      website: json['website'] as String?,
      address: json['address'] as String?,
      categories: (json['categories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      isVerified: json['isVerified'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString().split('.').last,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'contactNumber': contactNumber,
      'email': email,
      'website': website,
      'address': address,
      'categories': categories,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static ResourceType _typeFromString(String value) {
    switch (value.toLowerCase()) {
      case 'ngo':
        return ResourceType.ngo;
      case 'helpline':
        return ResourceType.helpline;
      case 'article':
        return ResourceType.article;
      case 'video':
        return ResourceType.video;
      case 'document':
        return ResourceType.document;
      default:
        return ResourceType.ngo;
    }
  }

  @override
  String toString() => 'ResourceModel(id: $id, title: $title, type: $type)';
}