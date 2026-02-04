import 'package:cloud_firestore/cloud_firestore.dart';

class AuditLogModel {
  final String logId;
  final String actorUid;
  final String action;
  final String resourceType;
  final String? resourceId;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;

  AuditLogModel({
    required this.logId,
    required this.actorUid,
    required this.action,
    required this.resourceType,
    this.resourceId,
    required this.timestamp,
    this.metadata,
  });

  factory AuditLogModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AuditLogModel(
      logId: doc.id,
      actorUid: data['actorUid'] ?? '',
      action: data['action'] ?? '',
      resourceType: data['resourceType'] ?? '',
      resourceId: data['resourceId'],
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      metadata: data['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'actorUid': actorUid,
      'action': action,
      'resourceType': resourceType,
      'resourceId': resourceId,
      'timestamp': Timestamp.fromDate(timestamp),
      'metadata': metadata,
    };
  }
}

// Common audit actions
class AuditActions {
  static const String downloadDoc = 'download_doc';
  static const String exportDoc = 'export_doc';
  static const String createCase = 'create_case';
  static const String updateCase = 'update_case';
  static const String changeRole = 'change_role';
  static const String viewSensitiveData = 'view_sensitive_data';
  static const String deleteData = 'delete_data';
}
