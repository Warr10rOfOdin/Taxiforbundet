import 'package:cloud_firestore/cloud_firestore.dart';

enum CaseCategory {
  employmentLaw('employmentLaw', 'Arbeidsrett'),
  licensingRegulation('licensingRegulation', 'Løyve og regulering'),
  taxAccounting('taxAccounting', 'Skatt og regnskap'),
  insuranceLiability('insuranceLiability', 'Forsikring og ansvar'),
  other('other', 'Annet');

  final String id;
  final String displayName;

  const CaseCategory(this.id, this.displayName);

  static CaseCategory fromString(String category) {
    return CaseCategory.values.firstWhere(
      (c) => c.id == category,
      orElse: () => CaseCategory.other,
    );
  }
}

enum CaseUrgency {
  today('today', 'I dag'),
  thisWeek('thisWeek', 'Denne uken'),
  notUrgent('notUrgent', 'Ikke haster');

  final String id;
  final String displayName;

  const CaseUrgency(this.id, this.displayName);

  static CaseUrgency fromString(String urgency) {
    return CaseUrgency.values.firstWhere(
      (u) => u.id == urgency,
      orElse: () => CaseUrgency.notUrgent,
    );
  }
}

enum CaseStatus {
  submitted('submitted', 'Sendt inn'),
  inReview('inReview', 'Under behandling'),
  needsInfo('needsInfo', 'Trenger mer info'),
  closed('closed', 'Lukket');

  final String id;
  final String displayName;

  const CaseStatus(this.id, this.displayName);

  static CaseStatus fromString(String status) {
    return CaseStatus.values.firstWhere(
      (s) => s.id == status,
      orElse: () => CaseStatus.submitted,
    );
  }
}

class CaseModel {
  final String caseId;
  final String createdByUid;
  final String? orgId;
  final CaseCategory category;
  final CaseUrgency urgency;
  final String subject;
  final String description;
  final CaseStatus status;
  final String? assignedToUid;
  final List<String> attachments;
  final List<CaseMessage> messages;
  final DateTime createdAt;
  final DateTime updatedAt;

  CaseModel({
    required this.caseId,
    required this.createdByUid,
    this.orgId,
    required this.category,
    required this.urgency,
    required this.subject,
    required this.description,
    this.status = CaseStatus.submitted,
    this.assignedToUid,
    this.attachments = const [],
    this.messages = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory CaseModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CaseModel(
      caseId: doc.id,
      createdByUid: data['createdByUid'] ?? '',
      orgId: data['orgId'],
      category: CaseCategory.fromString(data['category'] ?? 'other'),
      urgency: CaseUrgency.fromString(data['urgency'] ?? 'notUrgent'),
      subject: data['subject'] ?? '',
      description: data['description'] ?? '',
      status: CaseStatus.fromString(data['status'] ?? 'submitted'),
      assignedToUid: data['assignedToUid'],
      attachments: List<String>.from(data['attachments'] ?? []),
      messages: (data['messages'] as List<dynamic>?)
              ?.map((e) => CaseMessage.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'createdByUid': createdByUid,
      'orgId': orgId,
      'category': category.id,
      'urgency': urgency.id,
      'subject': subject,
      'description': description,
      'status': status.id,
      'assignedToUid': assignedToUid,
      'attachments': attachments,
      'messages': messages.map((m) => m.toMap()).toList(),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}

class CaseMessage {
  final String fromUid;
  final String message;
  final DateTime timestamp;

  CaseMessage({
    required this.fromUid,
    required this.message,
    required this.timestamp,
  });

  factory CaseMessage.fromMap(Map<String, dynamic> map) {
    return CaseMessage(
      fromUid: map['fromUid'] ?? '',
      message: map['message'] ?? '',
      timestamp: (map['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fromUid': fromUid,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }
}
