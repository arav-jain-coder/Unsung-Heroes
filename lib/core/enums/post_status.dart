enum PostStatus {
  draft,
  pending,
  approved,
  rejected,
  deleted,
}

extension PostStatusExtension on PostStatus {
  String get name {
    switch (this) {
      case PostStatus.draft:
        return 'Draft';
      case PostStatus.pending:
        return 'Pending Review';
      case PostStatus.approved:
        return 'Approved';
      case PostStatus.rejected:
        return 'Rejected';
      case PostStatus.deleted:
        return 'Deleted';
    }
  }
  
  String get value {
    return toString().split('.').last;
  }
  
  static PostStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'pending':
        return PostStatus.pending;
      case 'approved':
        return PostStatus.approved;
      case 'rejected':
        return PostStatus.rejected;
      case 'deleted':
        return PostStatus.deleted;
      default:
        return PostStatus.draft;
    }
  }
}