import 'package:cloud_firestore/cloud_firestore.dart';

enum ReportCategory {
  unfairCompetition('unfairCompetition', 'Urettferdig konkurranse'),
  regulatoryFriction('regulatoryFriction', 'Regulatoriske hindringer'),
  localAuthority('localAuthority', 'Lokale myndigheter'),
  platformDispatch('platformDispatch', 'Plattform/sentral'),
  safetyOperational('safetyOperational', 'Sikkerhet og drift');

  final String id;
  final String displayName;

  const ReportCategory(this.id, this.displayName);

  static ReportCategory fromString(String category) {
    return ReportCategory.values.firstWhere(
      (c) => c.id == category,
      orElse: () => ReportCategory.unfairCompetition,
    );
  }
}

class ReportModel {
  final String reportId;
  final String? createdByUid; // null if anonymous
  final String? orgId;
  final ReportCategory category;
  final String location; // County/municipality text
  final String description;
  final List<String> attachments;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  ReportModel({
    required this.reportId,
    this.createdByUid,
    this.orgId,
    required this.category,
    required this.location,
    required this.description,
    this.attachments = const [],
    this.status = 'submitted',
    required this.createdAt,
    required this.updatedAt,
  });

  factory ReportModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReportModel(
      reportId: doc.id,
      createdByUid: data['createdByUid'],
      orgId: data['orgId'],
      category: ReportCategory.fromString(data['category'] ?? ''),
      location: data['location'] ?? '',
      description: data['description'] ?? '',
      attachments: List<String>.from(data['attachments'] ?? []),
      status: data['status'] ?? 'submitted',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'createdByUid': createdByUid,
      'orgId': orgId,
      'category': category.id,
      'location': location,
      'description': description,
      'attachments': attachments,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}
