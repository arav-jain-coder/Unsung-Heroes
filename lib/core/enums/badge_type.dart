enum BadgeType {
  bronze,
  silver,
  gold,
  platinum,
  firstPost,
  contributor,
  ambassador,
  veteran,
  hero,
}

extension BadgeTypeExtension on BadgeType {
  String get name {
    switch (this) {
      case BadgeType.bronze:
        return 'Bronze Badge';
      case BadgeType.silver:
        return 'Silver Badge';
      case BadgeType.gold:
        return 'Gold Badge';
      case BadgeType.platinum:
        return 'Platinum Badge';
      case BadgeType.firstPost:
        return 'First Post';
      case BadgeType.contributor:
        return 'Contributor';
      case BadgeType.ambassador:
        return 'Ambassador';
      case BadgeType.veteran:
        return 'Veteran';
      case BadgeType.hero:
        return 'Hero';
    }
  }
  
  String get description {
    switch (this) {
      case BadgeType.bronze:
        return 'Awarded for 10 salutes';
      case BadgeType.silver:
        return 'Awarded for 50 salutes';
      case BadgeType.gold:
        return 'Awarded for 100 salutes';
      case BadgeType.platinum:
        return 'Awarded for 500 salutes';
      case BadgeType.firstPost:
        return 'Share your first hero story';
      case BadgeType.contributor:
        return 'Share 5 hero stories';
      case BadgeType.ambassador:
        return 'Share 20 hero stories';
      case BadgeType.veteran:
        return 'Active for 6 months';
      case BadgeType.hero:
        return 'Make exceptional impact';
    }
  }
  
  String get iconPath {
    // Return path to badge icon
    return 'assets/icons/badge_${toString().split('.').last}.png';
  }
  
  String get value {
    return toString().split('.').last;
  }
  
  static BadgeType fromString(String value) {
    return BadgeType.values.firstWhere(
      (e) => e.value == value.toLowerCase(),
      orElse: () => BadgeType.bronze,
    );
  }
}