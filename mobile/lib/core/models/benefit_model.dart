import 'package:cloud_firestore/cloud_firestore.dart';

class BenefitModel {
  final String benefitId;
  final String category;
  final String partnerName;
  final String description;
  final String howToUse;
  final String eligibility;
  final String contact;
  final DateTime? activeFrom;
  final DateTime? activeTo;

  BenefitModel({
    required this.benefitId,
    required this.category,
    required this.partnerName,
    required this.description,
    required this.howToUse,
    required this.eligibility,
    required this.contact,
    this.activeFrom,
    this.activeTo,
  });

  factory BenefitModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BenefitModel(
      benefitId: doc.id,
      category: data['category'] ?? '',
      partnerName: data['partnerName'] ?? '',
      description: data['description'] ?? '',
      howToUse: data['howToUse'] ?? '',
      eligibility: data['eligibility'] ?? '',
      contact: data['contact'] ?? '',
      activeFrom: (data['activeFrom'] as Timestamp?)?.toDate(),
      activeTo: (data['activeTo'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'category': category,
      'partnerName': partnerName,
      'description': description,
      'howToUse': howToUse,
      'eligibility': eligibility,
      'contact': contact,
      'activeFrom': activeFrom != null ? Timestamp.fromDate(activeFrom!) : null,
      'activeTo': activeTo != null ? Timestamp.fromDate(activeTo!) : null,
    };
  }

  bool get isActive {
    final now = DateTime.now();
    if (activeFrom != null && now.isBefore(activeFrom!)) return false;
    if (activeTo != null && now.isAfter(activeTo!)) return false;
    return true;
  }
}
