import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/onboarding_flow.dart';
import 'screens/home_screen.dart';
import 'screens/camera_screen.dart';
import 'screens/analysis_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/favorites_screen.dart';
// import 'screens/orders_screen.dart';
import 'screens/search_screen.dart';
import 'screens/social_feed_screen.dart';
import 'screens/virtual_tryon_screen.dart';
import 'screens/video_processing_screen.dart';
import 'widgets/bottom_navigation.dart';
import 'widgets/product_modal.dart';
import 'models/user_profile.dart';
import 'models/product.dart';
import 'utils/colors.dart';

void main() {
  runApp(const StyleSyncApp());
}

class StyleSyncApp extends StatelessWidget {
  const StyleSyncApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppState(),
      child: MaterialApp(
        title: 'StyleSync AI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          textTheme: GoogleFonts.interTextTheme(
            Theme.of(context).textTheme,
          ),
          scaffoldBackgroundColor: AppColors.neutral50,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(color: AppColors.neutral900),
          ),
        ),
        home: const MainApp(),
      ),
    );
  }
}

class AppState extends ChangeNotifier {
  String _currentScreen = 'onboarding';
  bool _isFirstTime = true;
  bool _showCameraTutorial = true;
  Product? _selectedProduct;
  String? _capturedImage;
  String? _capturedVideo;
  bool _isVideoMode = false;
  Product? _tryOnProduct;

  UserProfile _userProfile = UserProfile(
    name: 'Alex Johnson',
    email: 'alex.johnson@email.com',
    avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face',
    measurements: {
      'height': '5\'10"',
      'weight': '75 kg',
      'chest': '40"',
      'waist': '32"',
      'hips': '38"',
      'shirtSize': 'M',
      'pantSize': '32',
      'shoeSize': '9',
    },
    stylePreferences: ['Business Casual', 'Smart Casual', 'Minimalist'],
    skinTone: 'Fair-Medium',
    bodyType: 'Athletic',
  );

  // Getters
  String get currentScreen => _currentScreen;
  bool get isFirstTime => _isFirstTime;
  bool get showCameraTutorial => _showCameraTutorial;
  Product? get selectedProduct => _selectedProduct;
  String? get capturedImage => _capturedImage;
  String? get capturedVideo => _capturedVideo;
  bool get isVideoMode => _isVideoMode;
  Product? get tryOnProduct => _tryOnProduct;
  UserProfile get userProfile => _userProfile;

  // Methods
  void setCurrentScreen(String screen) {
    _currentScreen = screen;
    notifyListeners();
  }

  void completeOnboarding() {
    _isFirstTime = false;
    _currentScreen = 'home';
    notifyListeners();
  }

  void setSelectedProduct(Product? product) {
    _selectedProduct = product;
    notifyListeners();
  }

  void setCapturedImage(String? image) {
    _capturedImage = image;
    notifyListeners();
  }

  void setCapturedVideo(String? video) {
    _capturedVideo = video;
    notifyListeners();
  }

  void setVideoMode(bool mode) {
    _isVideoMode = mode;
    notifyListeners();
  }

  void setTryOnProduct(Product? product) {
    _tryOnProduct = product;
    notifyListeners();
  }

  void setShowCameraTutorial(bool show) {
    _showCameraTutorial = show;
    notifyListeners();
  }

  void updateUserProfile(UserProfile profile) {
    _userProfile = profile;
    notifyListeners();
  }
}

class MainApp extends StatelessWidget {
  const MainApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return Scaffold(
          body: Stack(
            children: [
              // Main content
              _buildCurrentScreen(context, appState),

              // Bottom navigation (only show on certain screens)
              if (_shouldShowBottomNav(appState.currentScreen) && !appState.isFirstTime)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: CustomBottomNavigation(
                    currentScreen: appState.currentScreen,
                    onScreenChange: appState.setCurrentScreen,
                  ),
                ),

              // Product modal
              if (appState.selectedProduct != null)
                ProductModal(
                  product: appState.selectedProduct!,
                  onClose: () => appState.setSelectedProduct(null),
                  onTryOn: () {
                    appState.setTryOnProduct(appState.selectedProduct);
                    appState.setCurrentScreen('virtual-tryon');
                    appState.setSelectedProduct(null);
                  },
                  userProfile: appState.userProfile,
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCurrentScreen(BuildContext context, AppState appState) {
    if (appState.isFirstTime && appState.currentScreen == 'onboarding') {
      return OnboardingFlow(
        onComplete: appState.completeOnboarding,
      );
    }

    switch (appState.currentScreen) {
      case 'home':
        return HomeScreen(
          onStartCapture: () {
            if (appState.showCameraTutorial) {
              appState.setCurrentScreen('camera-tutorial');
            } else {
              appState.setCurrentScreen('camera');
            }
          },
          onProductSelect: appState.setSelectedProduct,
          onSearch: () => appState.setCurrentScreen('search'),
          userProfile: appState.userProfile,
          onViewSocialFeed: () => appState.setCurrentScreen('social-feed'),
        );
      case 'camera':
        return CameraScreen(
          onCapture: (imageData, {String? videoData}) {
            if (videoData != null) {
              appState.setCapturedVideo(videoData);
              appState.setCurrentScreen('video-processing');
            } else {
              appState.setCapturedImage(imageData);
              appState.setCurrentScreen('analysis');
            }
          },
          onBack: () => appState.setCurrentScreen('home'),
          isVideoMode: appState.isVideoMode,
          onToggleVideoMode: appState.setVideoMode,
        );
      case 'video-processing':
        return VideoProcessingScreen(
          videoData: appState.capturedVideo,
          onComplete: () => appState.setCurrentScreen('analysis'),
          onBack: () => appState.setCurrentScreen('home'),
        );
      case 'analysis':
        return AnalysisScreen(
          capturedImage: appState.capturedImage,
          capturedVideo: appState.capturedVideo,
          onProductSelect: appState.setSelectedProduct,
          onTryOnProduct: (product) {
            appState.setTryOnProduct(product);
            appState.setCurrentScreen('virtual-tryon');
          },
          onBack: () => appState.setCurrentScreen('home'),
          userProfile: appState.userProfile,
          onAskPeople: () => appState.setCurrentScreen('social-feed'),
        );
      case 'virtual-tryon':
        return VirtualTryOnScreen(
          product: appState.tryOnProduct,
          userImage: appState.capturedImage,
          onBack: () => appState.setCurrentScreen('analysis'),
          onProceedToResult: () => appState.setCurrentScreen('home'), // Simplified
        );
      case 'search':
        return SearchScreen(
          onBack: () => appState.setCurrentScreen('home'),
          onProductSelect: appState.setSelectedProduct,
          userProfile: appState.userProfile,
        );
      case 'favorites':
        return FavoritesScreen(
          onProductSelect: appState.setSelectedProduct,
          onTryOnProduct: (product) {
            appState.setTryOnProduct(product);
            appState.setCurrentScreen('virtual-tryon');
          },
        );
      case 'orders':
        return OrdersScreen(
          onProductSelect: appState.setSelectedProduct,
        );
      case 'profile':
        return ProfileScreen(
          userProfile: appState.userProfile,
          onUpdateProfile: appState.updateUserProfile,
        );
      case 'social-feed':
        return SocialFeedScreen(
          onBack: () => appState.setCurrentScreen('home'),
        );
      default:
        return HomeScreen(
          onStartCapture: () {
            if (appState.showCameraTutorial) {
              appState.setCurrentScreen('camera-tutorial');
            } else {
              appState.setCurrentScreen('camera');
            }
          },
          onProductSelect: appState.setSelectedProduct,
          onSearch: () => appState.setCurrentScreen('search'),
          userProfile: appState.userProfile,
          onViewSocialFeed: () => appState.setCurrentScreen('social-feed'),
        );
    }
  }

  bool _shouldShowBottomNav(String screen) {
    final hiddenScreens = [
      'camera',
      'camera-tutorial',
      'onboarding',
      'virtual-tryon',
      'video-processing',
      'social-feed',
    ];
    return !hiddenScreens.contains(screen);
  }
}