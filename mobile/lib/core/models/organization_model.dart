import 'package:cloud_firestore/cloud_firestore.dart';

enum OrganizationType {
  ownerBusiness,
  taxisentral,
}

class OrganizationModel {
  final String orgId;
  final String name;
  final String? orgNumber;
  final OrganizationType type;
  final List<String> addresses;
  final List<ContactPerson> contactPersons;

  OrganizationModel({
    required this.orgId,
    required this.name,
    this.orgNumber,
    required this.type,
    this.addresses = const [],
    this.contactPersons = const [],
  });

  factory OrganizationModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return OrganizationModel(
      orgId: doc.id,
      name: data['name'] ?? '',
      orgNumber: data['orgNumber'],
      type: OrganizationType.values.firstWhere(
        (t) => t.name == data['type'],
        orElse: () => OrganizationType.ownerBusiness,
      ),
      addresses: List<String>.from(data['addresses'] ?? []),
      contactPersons: (data['contactPersons'] as List<dynamic>?)
              ?.map((e) => ContactPerson.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'orgNumber': orgNumber,
      'type': type.name,
      'addresses': addresses,
      'contactPersons': contactPersons.map((c) => c.toMap()).toList(),
    };
  }
}

class ContactPerson {
  final String name;
  final String? email;
  final String? phone;
  final String? role;

  ContactPerson({
    required this.name,
    this.email,
    this.phone,
    this.role,
  });

  factory ContactPerson.fromMap(Map<String, dynamic> map) {
    return ContactPerson(
      name: map['name'] ?? '',
      email: map['email'],
      phone: map['phone'],
      role: map['role'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
    };
  }
}
