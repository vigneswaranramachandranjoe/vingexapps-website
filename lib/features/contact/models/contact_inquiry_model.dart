class ContactInquiryModel {
  final String fullName;
  final String email;
  final String? companyName;
  final String projectType;
  final String budgetRange;
  final String projectTimeline;
  final String message;
  final DateTime createdAt;

  ContactInquiryModel({
    required this.fullName,
    required this.email,
    this.companyName,
    required this.projectType,
    required this.budgetRange,
    required this.projectTimeline,
    required this.message,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'companyName': companyName,
      'projectType': projectType,
      'budgetRange': budgetRange,
      'projectTimeline': projectTimeline,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
