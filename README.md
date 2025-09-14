# Flutter StyleSync AI App - Complete Setup Guide

## 1. Prerequisites & Initial Setup

### Create a new Flutter project:
```bash
git clone https://github.com/amasQIS-ai/StyleSync.git
cd stylesync_ai
```

## 2. Project Structure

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

## 3. Platform-specific Configuration

### Android Configuration (`android/app/src/main/AndroidManifest.xml`):
Add these permissions before the `<application>` tag:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.INTERNET" />
```

### 4. iOS Configuration (`ios/Runner/Info.plist`):
Add these keys before the closing `</dict>`:
```xml
<key>NSCameraUsageDescription</key>
<string>This app needs camera access to analyze your outfits and provide style recommendations</string>
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access for video recording</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs photo library access to save and select images</string>
```

## 5. Update minimum SDK versions:

### Android (`android/app/build.gradle`):
```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21  // Changed from default
        targetSdkVersion 34
    }
}
```

### 6. iOS (`ios/Podfile`):
```ruby
platform :ios, '12.0'  # Changed from default 9.0
```

## 7. Installation Steps



**Get dependencies**:
   ```bash
   flutter pub get
   ```

**Test the app**:
   ```bash
   flutter run
   ```

## 8. Key Features Implemented

- ✅ Onboarding flow with smooth animations
- ✅ Camera integration for photo/video capture
- ✅ Bottom navigation with state management
- ✅ Product recommendations UI
- ✅ User profile management
- ✅ Social feed interface
- ✅ Virtual try-on placeholder
- ✅ Search functionality
- ✅ Favorites and orders management
- ✅ Responsive design for both iOS and Android


## 9. Troubleshooting

- If camera issues occur, ensure permissions are granted
- For iOS build issues, run `cd ios && pod install`
- For Android build issues, clean and rebuild: `flutter clean && flutter pub get`
- Test on physical devices for camera functionality

The app will have a clean, modern UI with smooth animations and be fully compatible with both iOS and Android platforms.