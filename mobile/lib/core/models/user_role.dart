enum UserRole {
  owner('owner', 'Løyvehaver'),
  centralAdmin('centralAdmin', 'Taxisentral Admin'),
  ntStaff('ntStaff', 'NT Staff'),
  ntAdmin('ntAdmin', 'NT Admin');

  final String id;
  final String displayName;

  const UserRole(this.id, this.displayName);

  static UserRole fromString(String role) {
    return UserRole.values.firstWhere(
      (r) => r.id == role,
      orElse: () => UserRole.owner,
    );
  }
}

enum MembershipStatus {
  active('active', 'Aktiv'),
  pending('pending', 'Venter'),
  expired('expired', 'Utløpt'),
  passive('passive', 'Passiv');

  final String id;
  final String displayName;

  const MembershipStatus(this.id, this.displayName);

  static MembershipStatus fromString(String status) {
    return MembershipStatus.values.firstWhere(
      (s) => s.id == status,
      orElse: () => MembershipStatus.pending,
    );
  }
}
