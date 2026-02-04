import 'package:cloud_firestore/cloud_firestore.dart';

enum DocumentCategory {
  employment,
  hms,
  tariff,
  ethics,
  branding,
  governance,
  other,
}

enum DocumentVisibility {
  membersOnly,
  staffOnly,
  public,
}

class DocumentModel {
  final String docId;
  final String title;
  final DocumentCategory category;
  final List<String> tags;
  final String version;
  final String language;
  final String fileRef; // Storage path
  final String summary;
  final DateTime effectiveFrom;
  final DateTime updatedAt;
  final bool isOfflineAllowed;
  final DocumentVisibility visibility;
  final String? checksum;

  DocumentModel({
    required this.docId,
    required this.title,
    required this.category,
    this.tags = const [],
    required this.version,
    this.language = 'nb',
    required this.fileRef,
    required this.summary,
    required this.effectiveFrom,
    required this.updatedAt,
    this.isOfflineAllowed = false,
    this.visibility = DocumentVisibility.membersOnly,
    this.checksum,
  });

  factory DocumentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DocumentModel(
      docId: doc.id,
      title: data['title'] ?? '',
      category: DocumentCategory.values.firstWhere(
        (c) => c.name == data['category'],
        orElse: () => DocumentCategory.other,
      ),
      tags: List<String>.from(data['tags'] ?? []),
      version: data['version'] ?? '1.0',
      language: data['language'] ?? 'nb',
      fileRef: data['fileRef'] ?? '',
      summary: data['summary'] ?? '',
      effectiveFrom: (data['effectiveFrom'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isOfflineAllowed: data['isOfflineAllowed'] ?? false,
      visibility: DocumentVisibility.values.firstWhere(
        (v) => v.name == data['visibility'],
        orElse: () => DocumentVisibility.membersOnly,
      ),
      checksum: data['checksum'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'category': category.name,
      'tags': tags,
      'version': version,
      'language': language,
      'fileRef': fileRef,
      'summary': summary,
      'effectiveFrom': Timestamp.fromDate(effectiveFrom),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'isOfflineAllowed': isOfflineAllowed,
      'visibility': visibility.name,
      'checksum': checksum,
    };
  }

  String get categoryDisplayName {
    switch (category) {
      case DocumentCategory.employment:
        return 'Ansettelse';
      case DocumentCategory.hms:
        return 'HMS';
      case DocumentCategory.tariff:
        return 'Tariff';
      case DocumentCategory.ethics:
        return 'Etikk';
      case DocumentCategory.branding:
        return 'Merkevare';
      case DocumentCategory.governance:
        return 'Styrende dokumenter';
      case DocumentCategory.other:
        return 'Annet';
    }
  }
}
