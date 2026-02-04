# NT Owner Command Center

**Mobile app for taxi owners and employers who are members of Norges Taxiforbund (NT)**

A secure native mobile app (Android + iOS) that transforms NT's employer resources into actionable workflows: compliance checklists, calculators, document vault, legal support intake, and more.

---

## Table of Contents

1. [Overview](#overview)
2. [Features (MVP)](#features-mvp)
3. [Architecture](#architecture)
4. [Project Structure](#project-structure)
5. [Setup & Installation](#setup--installation)
6. [Firebase Configuration](#firebase-configuration)
7. [Running the App](#running-the-app)
8. [Development](#development)
9. [Security](#security)
10. [Deployment](#deployment)
11. [Contributing](#contributing)

---

## Overview

The NT Owner Command Center provides taxi owners/employers with:

- **Digital membership card** with QR code
- **Legal support** intake system ("panic button" + case submission)
- **Document library** with offline access to critical templates
- **Employer checklists** (hiring, HMS, work time planning, etc.)
- **Calculators** (holiday pay, revenue-share wages, overtime checks)
- **Push notifications** for regulatory changes
- **Reporting system** for advocacy and industry issues

### Why an App?

- ✅ **Push notifications** when rules/templates change
- ✅ **Offline access** to critical documents
- ✅ **Structured workflows** for complex employer tasks
- ✅ **One-tap legal support** with evidence upload
- ✅ **Secure vault** for compliance documentation

---

## Features (MVP)

### ✅ Implemented in v1.0

- **Authentication & RBAC**
  - Firebase Auth with email/password
  - Role-based access control (Owner, Central Admin, NT Staff, NT Admin)
  - Membership status gating

- **5-Tab Navigation**
  - Home: Quick actions and membership overview
  - Toolkit: Checklists & Calculators
  - Library: Document search and offline storage
  - Support: Legal help & case submission
  - Profile: Membership card with QR code

- **Core Models**
  - Users, Organizations, Documents, Checklists, Cases, Reports, Benefits, Audit Logs

- **Security**
  - Firestore Security Rules with least-privilege access
  - Storage Rules for file uploads
  - Audit logging for sensitive operations

### 🚧 Coming in Phase 2

- Case messaging threads
- Fleet driver certification tracking
- Benefits hub with QR redemption
- Advanced calculators
- Microlearning modules

---

## Architecture

### Mobile App

- **Framework:** Flutter 3.x
- **State Management:** Riverpod
- **Navigation:** go_router
- **Local Storage:** Hive (offline documents)

### Backend (Firebase)

- **Authentication:** Firebase Auth
- **Database:** Cloud Firestore
- **Storage:** Firebase Storage
- **Push Notifications:** Firebase Cloud Messaging
- **Functions:** Cloud Functions (optional)

### Design Pattern

- **Clean Architecture** with feature-first organization
- **SOLID principles**
- **Repository pattern** for data access

---

## Project Structure

```
Taxiforbundet/
├── mobile/                          # Flutter mobile app
│   ├── lib/
│   │   ├── core/                    # Core utilities
│   │   │   ├── config/              # Firebase config
│   │   │   ├── models/              # Data models
│   │   │   ├── router/              # Navigation
│   │   │   ├── theme/               # App theming
│   │   │   └── navigation/          # Bottom nav
│   │   ├── features/                # Feature modules
│   │   │   ├── auth/                # Authentication
│   │   │   ├── home/                # Home dashboard
│   │   │   ├── toolkit/             # Checklists & Calculators
│   │   │   ├── library/             # Document library
│   │   │   ├── support/             # Legal support
│   │   │   └── profile/             # User profile
│   │   └── main.dart
│   ├── android/                     # Android config
│   ├── ios/                         # iOS config
│   ├── pubspec.yaml                 # Dependencies
│   └── analysis_options.yaml        # Linting rules
├── firestore.rules                  # Firestore security rules
├── storage.rules                    # Storage security rules
├── firebase.json                    # Firebase config
├── firestore.indexes.json           # Database indexes
└── README.md

```

---

## Setup & Installation

### Prerequisites

- **Flutter SDK** 3.16.0 or later
- **Dart SDK** 3.0.0 or later
- **Firebase CLI** (for deployment)
- **Android Studio** (for Android development)
- **Xcode** (for iOS development, macOS only)
- **Git**

### 1. Clone the Repository

```bash
git clone https://github.com/Warr10rOfOdin/Taxiforbundet.git
cd Taxiforbundet
```

### 2. Install Flutter Dependencies

```bash
cd mobile
flutter pub get
```

### 3. Install Firebase CLI

```bash
npm install -g firebase-tools
firebase login
```

---

## Firebase Configuration

### 1. Create Firebase Projects

Create three Firebase projects for different environments:

- `nt-owner-dev` (Development)
- `nt-owner-staging` (Staging)
- `nt-owner-prod` (Production)

### 2. Configure FlutterFire

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase for your project
cd mobile
flutterfire configure --project=nt-owner-dev
```

This will:
- Generate `lib/core/config/firebase_options.dart`
- Create/update `android/app/google-services.json`
- Create/update `ios/Runner/GoogleService-Info.plist`

### 3. Deploy Security Rules

```bash
# From project root
firebase use nt-owner-dev
firebase deploy --only firestore:rules,storage:rules
```

### 4. Deploy Firestore Indexes

```bash
firebase deploy --only firestore:indexes
```

### 5. Enable Firebase Services

In Firebase Console, enable:

1. **Authentication**
   - Email/Password sign-in
   - (Optional) Google Sign-In for future

2. **Firestore Database**
   - Start in production mode
   - Deploy security rules

3. **Storage**
   - Start in production mode
   - Deploy storage rules

4. **Cloud Messaging**
   - Configure for push notifications

5. **Analytics** (optional but recommended)

---

## Running the App

### Development Mode

```bash
cd mobile

# Run on connected device/emulator
flutter run

# Run with specific flavor (future)
flutter run --flavor dev --dart-define=ENV=dev
```

### Build for Production

#### Android

```bash
flutter build apk --release
# or
flutter build appbundle --release
```

#### iOS

```bash
flutter build ios --release
# Then open Xcode to archive and upload
open ios/Runner.xcworkspace
```

---

## Development

### Code Style

- Follow **Dart Style Guide**
- Use `flutter analyze` before committing
- Run `flutter format .` to auto-format

### Linting

```bash
flutter analyze
```

### Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run integration tests
flutter test integration_test
```

### State Management (Riverpod)

Example provider:

```dart
final currentUserProvider = StreamProvider<UserModel?>((ref) async* {
  final authState = ref.watch(authStateProvider);
  // ... implementation
});
```

### Adding a New Feature

1. Create feature folder in `lib/features/`
2. Implement:
   - `data/` - Services and repositories
   - `providers/` - Riverpod providers
   - `presentation/` - UI (pages, widgets)
3. Add routes to `core/router/app_router.dart`
4. Update security rules if needed

---

## Security

### Authentication

- Email/password with Firebase Auth
- Membership status validation
- Role-based access control (RBAC)

### Firestore Security Rules

Located in `firestore.rules`. Key principles:

- **Least privilege:** Users can only access their own data + public resources
- **Role checks:** Admin operations require `ntAdmin` or `ntStaff` role
- **Membership gates:** Active membership required for content access

### Storage Security Rules

Located in `storage.rules`. Key features:

- File size limits (10MB images, 50MB documents)
- Content-type validation
- User ownership verification

### Audit Logging

All sensitive operations are logged to `auditLogs` collection:

```dart
await FirebaseFirestore.instance.collection('auditLogs').add({
  'actorUid': currentUser.uid,
  'action': 'download_doc',
  'resourceType': 'document',
  'resourceId': docId,
  'timestamp': FieldValue.serverTimestamp(),
});
```

### Best Practices

- ✅ Never log sensitive content (only metadata)
- ✅ Use signed URLs for file downloads (short-lived)
- ✅ Encrypt data at rest (Firebase default)
- ✅ TLS for all network traffic
- ✅ Optional: App lock with biometrics

---

## Deployment

### Environments

- **Dev:** `nt-owner-dev` - For development and testing
- **Staging:** `nt-owner-staging` - Pre-production testing
- **Prod:** `nt-owner-prod` - Live production

### Deploying Security Rules

```bash
# Switch environment
firebase use nt-owner-prod

# Deploy rules
firebase deploy --only firestore:rules,storage:rules
```

### Deploying to App Stores

#### Google Play (Android)

1. Build release bundle: `flutter build appbundle --release`
2. Upload to Google Play Console
3. Fill in store listing
4. Submit for review

#### App Store (iOS)

1. Build release: `flutter build ios --release`
2. Open Xcode: `open ios/Runner.xcworkspace`
3. Archive and upload via Xcode
4. Submit for review in App Store Connect

### CI/CD

GitHub Actions workflow (`.github/workflows/ci.yml`):

- ✅ Automated testing on PR
- ✅ Build verification
- ✅ Deployment to Firebase (staging)

---

## Contributing

### Branch Strategy

- `main` - Production-ready code
- `develop` - Integration branch
- `feature/*` - Feature branches
- `claude/*` - AI-assisted development branches

### Pull Request Process

1. Create feature branch from `develop`
2. Make changes with descriptive commits
3. Run `flutter analyze` and `flutter test`
4. Open PR to `develop`
5. Require 1 approval before merge

### Commit Message Format

```
<type>: <subject>

<body>

https://claude.ai/code/session_01NzXZmYSGpr936kAhr5QLiU
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

---

## Support & Contact

- **NT Support:** +47 123 45 678 (Mon-Fri 08:00-16:00)
- **Email:** support@taxiforbundet.no
- **Developer:** contact@taxiforbundet.no

---

## License

Proprietary - © 2024 Norges Taxiforbundet

---

## Roadmap

### v1.0 (MVP) - Q1 2024 ✅
- Authentication & RBAC
- Document library with offline
- Employer checklists
- Legal support intake
- Basic calculators

### v1.1 - Q2 2024
- Case messaging
- Benefits hub
- Advanced calculators
- Push notification preferences

### v2.0 - Q3 2024
- Fleet driver tracking
- Microlearning modules
- Compliance scoring
- Advanced reporting

---

**Built with ❤️ for Norwegian taxi owners**
