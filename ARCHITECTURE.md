# NT Owner App - Architecture Documentation

## Overview

This document describes the technical architecture of the NT Owner Command Center mobile application.

---

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     Mobile App (Flutter)                     │
│  ┌─────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │Presentation │  │   Business   │  │   Data Layer     │   │
│  │   Layer     │─>│    Logic     │─>│  (Repositories)  │   │
│  │   (UI)      │  │  (Providers) │  │                  │   │
│  └─────────────┘  └──────────────┘  └──────────────────┘   │
└──────────────────────────┬──────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│                   Firebase Backend                           │
│  ┌──────────┐  ┌───────────┐  ┌─────────┐  ┌────────────┐  │
│  │   Auth   │  │ Firestore │  │ Storage │  │    FCM     │  │
│  └──────────┘  └───────────┘  └─────────┘  └────────────┘  │
│  ┌──────────┐  ┌───────────┐                                │
│  │Analytics │  │ Functions │                                │
│  └──────────┘  └───────────┘                                │
└─────────────────────────────────────────────────────────────┘
```

---

## Mobile App Architecture

### Clean Architecture Layers

#### 1. Presentation Layer

**Location:** `lib/features/*/presentation/`

**Responsibilities:**
- UI components (Pages, Widgets)
- User interaction handling
- State observation (Riverpod consumers)

**Example:**
```dart
// lib/features/home/presentation/pages/home_page.dart
class HomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return Scaffold(...);
  }
}
```

#### 2. Business Logic Layer

**Location:** `lib/features/*/providers/`

**Responsibilities:**
- State management (Riverpod providers)
- Business rules
- Use cases

**Example:**
```dart
// lib/features/auth/providers/auth_providers.dart
final currentUserProvider = StreamProvider<UserModel?>((ref) async* {
  final authState = ref.watch(authStateProvider);
  // Business logic here
});
```

#### 3. Data Layer

**Location:** `lib/features/*/data/`

**Responsibilities:**
- Data sources (Firebase, local storage)
- API calls
- Data transformation

**Example:**
```dart
// lib/features/auth/data/auth_service.dart
class AuthService {
  Future<UserModel?> signInWithEmailAndPassword(...) async {
    // Firebase Auth interaction
  }
}
```

---

## State Management (Riverpod)

### Provider Types Used

1. **Provider** - Immutable, computed values
2. **StateNotifierProvider** - Mutable state with notifications
3. **StreamProvider** - Reactive streams (Firebase real-time)
4. **FutureProvider** - Async operations

### Example Flow

```dart
// 1. Service Provider
final authServiceProvider = Provider((ref) => AuthService());

// 2. Auth State Stream
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

// 3. Computed User Data
final currentUserProvider = StreamProvider<UserModel?>((ref) async* {
  final authState = ref.watch(authStateProvider);
  // Transform auth state to user model
});

// 4. UI Consumption
class HomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return user.when(
      data: (user) => Text(user.displayName),
      loading: () => CircularProgressIndicator(),
      error: (err, stack) => Text('Error: $err'),
    );
  }
}
```

---

## Data Models

### Firestore Collections

```
users/
  {userId}
    - email: string
    - displayName: string
    - role: string (owner|centralAdmin|ntStaff|ntAdmin)
    - membershipStatus: string (active|pending|expired|passive)
    - orgId: string?
    - createdAt: timestamp

organizations/
  {orgId}
    - name: string
    - orgNumber: string?
    - type: string (ownerBusiness|taxisentral)

documents/
  {docId}
    - title: string
    - category: string
    - fileRef: string (storage path)
    - summary: string
    - isOfflineAllowed: boolean
    - visibility: string (membersOnly|staffOnly|public)

checklists/
  {checklistId}
    - title: string
    - category: string
    - steps: array<{title, why, actions[], docLinks[]}>

cases/
  {caseId}
    - createdByUid: string
    - category: string
    - urgency: string
    - status: string
    - description: string
    - attachments: array<string>

auditLogs/
  {logId}
    - actorUid: string
    - action: string
    - resourceType: string
    - timestamp: timestamp
```

### Model Classes

All models extend from Firestore documents:

```dart
class UserModel {
  final String uid;
  final String email;
  final UserRole role;

  factory UserModel.fromFirestore(DocumentSnapshot doc) {...}
  Map<String, dynamic> toFirestore() {...}
}
```

---

## Security Architecture

### Authentication Flow

```
1. User enters email/password
2. Firebase Auth validates credentials
3. App fetches user document from Firestore
4. RBAC checks membership status + role
5. Grant/deny access to features
```

### Role-Based Access Control (RBAC)

```dart
enum UserRole {
  owner,        // Basic member access
  centralAdmin, // Taxisentral admin
  ntStaff,      // NT support staff
  ntAdmin,      // Full admin access
}

// Usage
if (user.role == UserRole.ntAdmin) {
  // Allow admin actions
}
```

### Security Rules (Firestore)

Key principles:

1. **Authentication required** for all reads/writes
2. **Membership status** gates content access
3. **Role checks** for admin operations
4. **Owner-only** for personal data
5. **Immutable audit logs**

Example:
```javascript
match /documents/{docId} {
  allow read: if isActiveMember() && (
    resource.data.visibility == 'membersOnly'
  );
  allow write: if isAdmin();
}
```

---

## Offline Support

### Strategy

1. **Hive** for local key-value storage
2. **Firestore cache** for automatic offline sync
3. **Offline flag** on documents (`isOfflineAllowed`)

### Implementation

```dart
// Download document for offline use
final box = await Hive.openBox('documents');
await box.put(docId, documentBytes);

// Read offline
final cachedDoc = box.get(docId);
```

---

## Navigation

### Router (go_router)

```dart
GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (_, __) => SplashPage()),
    GoRoute(path: '/login', builder: (_, __) => LoginPage()),
    StatefulShellRoute.indexedStack(
      branches: [
        // Home, Toolkit, Library, Support, Profile tabs
      ],
    ),
  ],
);
```

### Deep Linking

Support for:
- Notification deep links → `/support?caseId=123`
- Document links → `/library?docId=abc`

---

## Push Notifications

### Flow

```
1. User opts in to notification category
2. FCM token stored in user document
3. Admin creates notification via admin panel
4. Cloud Function sends FCM messages
5. App handles foreground/background notifications
6. Deep link to relevant content
```

### Categories

- `critical` - Regulatory changes (default ON)
- `templates` - Document updates
- `tariff` - Tariff agreement changes
- `benefits` - Partner offers (default OFF)

---

## File Upload/Download

### Upload Flow

```
1. User picks file (image/PDF)
2. Validate file type + size
3. Upload to Firebase Storage: /cases/{caseId}/{filename}
4. Set metadata: {uploadedBy: uid, timestamp}
5. Store download URL in Firestore
6. Log to audit logs
```

### Security

- Max 10MB for images
- Max 50MB for PDFs
- Content-type validation
- Signed URLs with 1-hour expiry

---

## Error Handling

### Strategy

1. **Firebase errors** → User-friendly Norwegian messages
2. **Network errors** → Offline mode + retry logic
3. **Validation errors** → Inline form errors
4. **Unexpected errors** → Log + show generic message

### Example

```dart
try {
  await authService.signIn(email, password);
} on FirebaseAuthException catch (e) {
  final message = switch (e.code) {
    'user-not-found' => 'Bruker ikke funnet',
    'wrong-password' => 'Feil passord',
    _ => 'En feil oppstod: ${e.message}',
  };
  showError(message);
}
```

---

## Performance Optimizations

### Implemented

- ✅ Image caching (cached_network_image)
- ✅ Lazy loading (ListView.builder)
- ✅ Firestore query limits
- ✅ Offline-first for critical docs

### Future

- [ ] Pagination for large lists
- [ ] Image compression before upload
- [ ] Background sync for offline changes

---

## Testing Strategy

### Unit Tests

Test business logic in isolation:

```dart
test('Holiday pay calculator', () {
  final result = calculateHolidayPay(salary: 50000, period: 12);
  expect(result, equals(6000)); // 12% of 50000
});
```

### Widget Tests

Test UI components:

```dart
testWidgets('Login page shows email field', (tester) async {
  await tester.pumpWidget(MaterialApp(home: LoginPage()));
  expect(find.byType(TextFormField), findsNWidgets(2));
});
```

### Integration Tests

Test full flows (auth, navigation):

```dart
testWidgets('User can log in and see home page', (tester) async {
  // ... full flow test
});
```

---

## CI/CD Pipeline

### GitHub Actions

```yaml
1. Analyze & Lint
   - flutter analyze
   - dart format --check

2. Run Tests
   - flutter test --coverage

3. Build
   - Android: flutter build apk
   - iOS: flutter build ios --no-codesign

4. Deploy (main branch only)
   - firebase deploy --only firestore:rules,storage:rules
```

---

## Scalability Considerations

### Current Limits

- Firestore: 1M reads/day (free tier)
- Storage: 5GB (free tier)
- Cloud Functions: 2M invocations/month (free tier)

### When to Scale

If exceeding free tier, consider:

1. **Paid Firebase plan** (Blaze)
2. **CDN** for static documents
3. **Private server** for heavy operations
4. **Database sharding** by county/region

---

## Deployment Environments

| Environment | Firebase Project | Purpose |
|-------------|------------------|---------|
| Dev | `nt-owner-dev` | Development & testing |
| Staging | `nt-owner-staging` | Pre-production QA |
| Production | `nt-owner-prod` | Live app |

---

## Admin Panel (Future)

Separate Next.js app for NT staff:

- User management (roles, membership status)
- Content management (upload docs, checklists)
- Case management (assign, respond)
- Notifications (create, send)
- Analytics dashboard

---

## Monitoring & Analytics

### Firebase Analytics

Track:
- User engagement (screen views, time spent)
- Feature usage (checklist opens, calculator uses)
- Support patterns (case categories, urgency)

### Crashlytics

- Real-time crash reporting
- Non-fatal error tracking
- User flow before crash

---

## Security Checklist

- ✅ Firebase Security Rules deployed
- ✅ Storage Rules deployed
- ✅ HTTPS-only (App Transport Security)
- ✅ API keys restricted (Firebase console)
- ✅ Audit logging for sensitive operations
- ✅ No hardcoded secrets
- ✅ Content-type validation on uploads
- ✅ File size limits enforced

---

## Future Architecture Improvements

1. **Multi-tenancy** - Support for multiple taxi organizations
2. **GraphQL API** - Replace direct Firestore calls
3. **Event sourcing** - For complex state changes
4. **Microservices** - If backend logic grows
5. **WebSockets** - Real-time case messaging

---

## References

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Guide](https://riverpod.dev)
- [Firebase for Flutter](https://firebase.google.com/docs/flutter/setup)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

---

**Last Updated:** 2024-02-04
**Version:** 1.0
