# Firebase Setup Guide

This guide explains how to configure Firebase for the SUP4 E-Commerce app.

## Prerequisites

- A Firebase project created at [Firebase Console](https://console.firebase.google.com)
- Flutter CLI installed
- A Google account

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Create a project"
3. Enter project name (e.g., "sup4-ecommerce")
4. Follow the setup wizard

## Step 2: Enable Services

### Authentication
1. In Firebase Console, go to **Authentication**
2. Click **Get Started**
3. Enable **Email/Password** provider
4. (Optional) Enable **Google** provider

### Firestore Database
1. Go to **Firestore Database**
2. Click **Create database**
3. Start in **production mode**
4. Select a location close to your users

### Storage (for product images)
1. Go to **Storage**
2. Click **Get Started**
3. Keep default security rules for now

## Step 3: Configure Flutter App

### For Android

1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/`
3. Add to `android/build.gradle`:
```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.3.15'
}
```

4. Add to `android/app/build.gradle`:
```gradle
apply plugin: 'com.google.gms.google-services'

dependencies {
    implementation 'com.google.firebase:firebase-analytics'
    implementation 'com.google.firebase:firebase-auth'
    implementation 'com.google.firebase:firebase-firestore'
    implementation 'com.google.firebase:firebase-storage'
}
```

### For iOS

1. Download `GoogleService-Info.plist` from Firebase Console
2. Open iOS project: `ios/Runner.xcworkspace`
3. Drag `GoogleService-Info.plist` into Xcode
4. Ensure it's added to the Runner target

## Step 4: Initialize Firebase in App

Update `lib/main.dart`:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: MyApp()));
}
```

## Step 5: Update Service Implementations

Create `lib/services/implementations/firebase_auth_service.dart`:

```dart
import 'package:firebase_auth/firebase_auth.dart';
import '../auth_service.dart';

class FirebaseAuthService implements AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // ... implement other methods
}
```

## Step 6: Firestore Security Rules

Set these rules in Firestore console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    
    // Products collection (public read, admin write)
    match /products/{document=**} {
      allow read: if true;
      allow write: if request.auth.token.admin == true;
    }
    
    // Orders collection
    match /orders/{orderId} {
      allow read: if request.auth.uid == resource.data.userId;
      allow write: if request.auth.uid == request.resource.data.userId;
    }
    
    // Admin only
    match /promotions/{document=**} {
      allow read, write: if request.auth.token.admin == true;
    }
  }
}
```

## Testing Firebase Locally

1. Install Firebase Emulator:
   ```bash
   npm install -g firebase-tools
   ```

2. Start emulator:
   ```bash
   firebase emulators:start
   ```

3. Connect Flutter app in development mode

## Deployment

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

For detailed Firebase deployment guide, see [Firebase Documentation](https://firebase.google.com/docs/flutter/setup).
