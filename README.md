# Flutter StyleSync AI App - Complete Setup Guide

## 1. Prerequisites & Initial Setup

### Create a new Flutter project:
```bash
flutter create stylesync_ai
cd stylesync_ai
```

### Update `pubspec.yaml` with required dependencies:
```yaml
name: stylesync_ai
description: AI-powered fashion styling app
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  camera: ^0.10.5+5
  image_picker: ^1.0.4
  video_player: ^2.7.2
  permission_handler: ^11.0.1
  cached_network_image: ^3.3.0
  flutter_svg: ^2.0.7
  google_fonts: ^6.1.0
  provider: ^6.0.5
  shared_preferences: ^2.2.2
  http: ^1.1.0
  path_provider: ^2.1.1
  flutter_rating_bar: ^4.0.1
  shimmer: ^3.0.0
  lottie: ^2.7.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/animations/
```

## 2. Project Structure

Create the following folder structure in your `lib` directory:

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

## 3. Platform-specific Configuration

### Android Configuration (`android/app/src/main/AndroidManifest.xml`):
Add these permissions before the `<application>` tag:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.INTERNET" />
```

### iOS Configuration (`ios/Runner/Info.plist`):
Add these keys before the closing `</dict>`:
```xml
<key>NSCameraUsageDescription</key>
<string>This app needs camera access to analyze your outfits and provide style recommendations</string>
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access for video recording</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs photo library access to save and select images</string>
```

## 4. Update minimum SDK versions:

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

### iOS (`ios/Podfile`):
```ruby
platform :ios, '12.0'  # Changed from default 9.0
```

## 5. Installation Steps

1. **Create the Flutter project** (if not already done):
   ```bash
   flutter create stylesync_ai
   cd stylesync_ai
   ```

2. **Replace the contents** of `pubspec.yaml` with the version provided above

3. **Get dependencies**:
   ```bash
   flutter pub get
   ```

4. **Create all the folders** mentioned in the project structure

5. **Add the files** I'll provide in the next sections to their respective locations

6. **Update platform configurations** as mentioned above

7. **Test the app**:
   ```bash
   flutter run
   ```

## 6. Key Features Implemented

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

## 7. Next Steps After Setup

1. **Run the app** to ensure everything works
2. **Customize colors and gradients** in `utils/colors.dart`
3. **Add your actual API endpoints** in `services/api_service.dart`
4. **Implement backend integration** for AI analysis
5. **Add authentication** if required
6. **Test on both Android and iOS devices**
7. **Add app icons and splash screens**

## 8. Troubleshooting

- If camera issues occur, ensure permissions are granted
- For iOS build issues, run `cd ios && pod install`
- For Android build issues, clean and rebuild: `flutter clean && flutter pub get`
- Test on physical devices for camera functionality

The app will have a clean, modern UI with smooth animations and be fully compatible with both iOS and Android platforms.