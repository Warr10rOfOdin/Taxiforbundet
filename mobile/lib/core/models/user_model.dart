import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_role.dart';

class UserModel {
  final String uid;
  final String email;
  final String? phone;
  final String displayName;
  final UserRole role;
  final String? orgId;
  final MembershipStatus membershipStatus;
  final String? countyAssociation;
  final DateTime createdAt;
  final DateTime? lastLoginAt;

  UserModel({
    required this.uid,
    required this.email,
    this.phone,
    required this.displayName,
    required this.role,
    this.orgId,
    required this.membershipStatus,
    this.countyAssociation,
    required this.createdAt,
    this.lastLoginAt,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      phone: data['phone'],
      displayName: data['displayName'] ?? '',
      role: UserRole.fromString(data['role'] ?? 'owner'),
      orgId: data['orgId'],
      membershipStatus: MembershipStatus.fromString(data['membershipStatus'] ?? 'pending'),
      countyAssociation: data['countyAssociation'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastLoginAt: (data['lastLoginAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'phone': phone,
      'displayName': displayName,
      'role': role.id,
      'orgId': orgId,
      'membershipStatus': membershipStatus.id,
      'countyAssociation': countyAssociation,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastLoginAt': lastLoginAt != null ? Timestamp.fromDate(lastLoginAt!) : null,
    };
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? phone,
    String? displayName,
    UserRole? role,
    String? orgId,
    MembershipStatus? membershipStatus,
    String? countyAssociation,
    DateTime? createdAt,
    DateTime? lastLoginAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      orgId: orgId ?? this.orgId,
      membershipStatus: membershipStatus ?? this.membershipStatus,
      countyAssociation: countyAssociation ?? this.countyAssociation,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    );
  }

  bool get isActive => membershipStatus == MembershipStatus.active;

  bool get canAccessContent => isActive && (
    role == UserRole.owner ||
    role == UserRole.centralAdmin ||
    role == UserRole.ntStaff ||
    role == UserRole.ntAdmin
  );

  bool get isAdmin => role == UserRole.ntAdmin || role == UserRole.ntStaff;
}
