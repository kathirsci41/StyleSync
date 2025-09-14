# 🎨 StyleSync AI – Flutter App

A cross-platform AI-powered fashion assistant built with Flutter.  
StyleSync helps users capture outfits, analyze styles, explore recommendations, and manage their fashion journey with a clean, modern UI.

---

## 🚀 Quick Start

```sh
# Clone the repository
git clone https://github.com/amasQIS-ai/StyleSync.git
cd StyleSync

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## 📂 Project Structure

```
lib/
├── main.dart
├── models/
│   ├── user_profile.dart
│   └── product.dart
├── screens/
│   ├── onboarding_flow.dart
│   ├── home_screen.dart
│   ├── camera_screen.dart
│   ├── analysis_screen.dart
│   ├── profile_screen.dart
│   ├── favorites_screen.dart
│   ├── orders_screen.dart
│   ├── search_screen.dart
│   ├── social_feed_screen.dart
│   ├── virtual_tryon_screen.dart
│   └── video_processing_screen.dart
├── widgets/
│   ├── bottom_navigation.dart
│   ├── product_modal.dart
│   └── common/
│       ├── custom_button.dart
│       ├── custom_card.dart
│       └── gradient_container.dart
├── utils/
│   ├── colors.dart
│   ├── text_styles.dart
│   └── constants.dart
└── services/
    ├── camera_service.dart
    ├── permission_service.dart
    └── api_service.dart
```

---

## ⚙️ Platform Configuration

### ✅ Android (`android/app/src/main/AndroidManifest.xml`)

Add permissions before `<application>`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.INTERNET" />
```

Update `android/app/build.gradle`:

```gradle
android {
    compileSdkVersion 34
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }
}
```

---

### ✅ iOS (`ios/Runner/Info.plist`)

Add these keys before `</dict>`:

```xml
<key>NSCameraUsageDescription</key>
<string>This app needs camera access to analyze your outfits and provide style recommendations</string>
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access for video recording</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs photo library access to save and select images</string>
```

Update `ios/Podfile`:

```ruby
platform :ios, '12.0'
```

---

## ✨ Features

- 🧭 Onboarding flow with smooth animations
- 📸 Camera integration for photo/video capture
- 📱 Bottom navigation with state management
- 🛍️ Product recommendations UI
- 👤 User profile management
- 📰 Social feed interface
- 👗 Virtual try-on placeholder
- 🔎 Search functionality
- ❤️ Favorites & orders management
- 🎨 Responsive design for both iOS & Android

---

## 🛠️ Troubleshooting

- **Camera not working?** → Check app permissions.
- **iOS build issues?** → Run:
  ```sh
  cd ios && pod install
  ```
- **Android build issues?** → Clean & rebuild:
  ```sh
  flutter clean && flutter pub get
  ```
- **Always test on physical devices for camera & video features.**

---

## License

MIT