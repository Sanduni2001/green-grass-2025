# Green Grass

A modern Flutter mobile application for managing and reviewing media content including books, movies, songs, and teledramas. Built as part of Year 2 Semester 2 Mobile Application Development coursework.

## 📱 Features

- **User Authentication**

  - Email/password registration and login
  - Email verification
  - Password reset functionality
  - Secure user profile management

- **Media Management**

  - Browse books, movies, songs, and teledramas
  - Detailed media information
  - Media search functionality
  - Image carousel and visual content

- **Reviews & Ratings**

  - Rate and review media items
  - View community reviews and comments
  - Interactive review system

- **User Profile**

  - Personal profile management
  - FAQ section
  - Help & Support

- **Modern UI/UX**
  - Dark/Light theme support
  - Responsive design
  - Smooth animations and transitions
  - Shimmer loading effects

## 🛠️ Tech Stack

- **Framework**: Flutter 3.7.0+
- **State Management**: GetX
- **Backend Services**:
  - Firebase Authentication
  - Cloud Firestore
  - Firebase Storage
- **Media Management**: Cloudinary
- **UI Components**: Material Design, Cupertino Icons
- **Additional Packages**:
  - Cached Network Images
  - Image Picker
  - Rating Bar
  - Google Fonts
  - Internationalization (Intl)

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.7.0 or higher)
- [Dart SDK](https://dart.dev/get-dart) (comes with Flutter)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/)
- [Xcode](https://developer.apple.com/xcode/) (for iOS development on macOS)
- [Firebase CLI](https://firebase.google.com/docs/cli) (optional, for Firebase setup)
- [Git](https://git-scm.com/)

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone <repository-url>
cd green-grass-2025
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Add your app to the Firebase project:
   - For Android: Add the `google-services.json` file to `android/app/`
   - For iOS: Add the `GoogleService-Info.plist` file to `ios/Runner/`
   - For macOS: Add the `GoogleService-Info.plist` file to `macos/Runner/`
3. Enable the following Firebase services:
   - Authentication (Email/Password)
   - Cloud Firestore
   - Firebase Storage

### 4. Configure Cloudinary (Optional)

If using Cloudinary for media management, configure your credentials in the app configuration.

### 5. Run the App

```bash
# Run on connected device/emulator
flutter run

# Run on specific platform
flutter run -d android
flutter run -d ios
flutter run -d web
```

## 📁 Project Structure

```
lib/
├── app/                    # App configuration and entry point
│   ├── app.dart
│   └── app_config.dart
├── core/                   # Core utilities and shared code
│   ├── constants/         # App constants (colors, strings, dimensions)
│   ├── navigation/        # Routing configuration
│   ├── services/          # Core services (Firebase, Auth, Storage)
│   ├── theme/             # Theme configuration
│   ├── utils/             # Utility functions
│   └── widget/            # Shared widgets
├── features/              # Feature modules
│   ├── auth/              # Authentication feature
│   │   ├── controllers/
│   │   ├── models/
│   │   └── screens/
│   ├── home/              # Home screen feature
│   ├── media/             # Media browsing feature
│   ├── profile/           # User profile feature
│   ├── reviews/           # Reviews feature
│   └── search/            # Search feature
├── shared/                # Shared widgets and utilities
│   └── widgets/
└── main.dart              # Application entry point
```

## 🔧 Configuration

### Environment Setup

The app uses Firebase for backend services. Make sure to:

1. Configure Firebase projects for each platform (Android, iOS, Web, macOS)
2. Update `firebase_options.dart` if needed (usually auto-generated)
3. Set up Firestore security rules
4. Configure Firebase Storage rules

### Build Configuration

- **Android**: Minimum SDK 21 (Android 5.0)
- **iOS**: Minimum iOS 12.0
- **Web**: Modern browsers with JavaScript enabled

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## 📦 Building for Production

### Android

```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

### iOS

```bash
# Build for iOS
flutter build ios --release
```

### Web

```bash
# Build for web
flutter build web --release
```

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Code Style

This project follows the [Effective Dart](https://dart.dev/guides/language/effective-dart) style guide and uses `flutter_lints` for code analysis.

Run the linter:

```bash
flutter analyze
```

## 🐛 Known Issues

- None at the moment. Please report any issues you encounter.

## 📄 License

This project is part of academic coursework. All rights reserved.

## 👥 Authors

- Development Team - Year 2 Semester 2 Mobile Application Development

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- All open-source package contributors

## 📞 Support

For support, please open an issue in the repository or contact the development team.

---

**Note**: This is an academic project developed for educational purposes.
