import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'StyleSync AI';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'AI-powered fashion assistant';

  // Spacing
  static const double spacing2 = 2.0;
  static const double spacing4 = 4.0;
  static const double spacing6 = 6.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;
  static const double spacing64 = 64.0;

  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;
  static const double radiusXXLarge = 24.0;
  static const double radiusRound = 999.0;

  // Sizes
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXLarge = 48.0;

  static const double buttonHeightSmall = 32.0;
  static const double buttonHeightMedium = 44.0;
  static const double buttonHeightLarge = 56.0;

  static const double avatarSizeSmall = 32.0;
  static const double avatarSizeMedium = 48.0;
  static const double avatarSizeLarge = 64.0;
  static const double avatarSizeXLarge = 96.0;

  // Layout
  static const double maxContentWidth = 1200.0;
  static const double gridSpacing = 16.0;
  static const double cardElevation = 2.0;
  static const double modalElevation = 8.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration animationXSlow = Duration(milliseconds: 800);

  // Camera Settings
  static const double cameraAspectRatio = 3 / 4;
  static const int imageQuality = 85;
  static const int maxImageWidth = 1080;
  static const int maxImageHeight = 1440;

  // Social Feed
  static const int postsPerPage = 20;
  static const double postImageAspectRatio = 1.0;

  // Product Grid
  static const int productsPerRow = 2;
  static const double productCardAspectRatio = 0.75;

  // Search
  static const int maxSearchResults = 50;
  static const int searchHistoryLimit = 10;

  // Onboarding
  static const int onboardingSteps = 3;

  // Error Messages
  static const String errorGeneral = 'Something went wrong. Please try again.';
  static const String errorNetwork = 'No internet connection. Please check your network.';
  static const String errorCamera = 'Camera access denied. Please enable camera permissions.';
  static const String errorPermission = 'Permission denied. Please grant required permissions.';
  static const String errorImageLoad = 'Failed to load image. Please try again.';

  // Success Messages
  static const String successSaved = 'Successfully saved!';
  static const String successUpdated = 'Successfully updated!';
  static const String successDeleted = 'Successfully deleted!';

  // Placeholder Texts
  static const String placeholderSearch = 'Search styles, brands, trends...';
  static const String placeholderNoResults = 'No results found';
  static const String placeholderLoading = 'Loading...';
  static const String placeholderEmpty = 'Nothing here yet';

  // Button Labels
  static const String buttonContinue = 'Continue';
  static const String buttonGetStarted = 'Get Started';
  static const String buttonSave = 'Save';
  static const String buttonCancel = 'Cancel';
  static const String buttonDelete = 'Delete';
  static const String buttonEdit = 'Edit';
  static const String buttonShare = 'Share';
  static const String buttonTryOn = 'Try On';
  static const String buttonAddToCart = 'Add to Cart';
  static const String buttonViewDetails = 'View Details';

  // Navigation Labels
  static const String navHome = 'Home';
  static const String navCamera = 'Camera';
  static const String navFavorites = 'Favorites';
  static const String navProfile = 'Profile';
  static const String navSearch = 'Search';

  // Feature Labels
  static const String featureCameraCapture = 'Camera Capture';
  static const String featureStyleAnalysis = 'Style Analysis';
  static const String featureVirtualTryOn = 'Virtual Try-On';
  static const String featureSocialFeed = 'Social Feed';
  static const String featureRecommendations = 'Recommendations';

  // Asset Paths
  static const String assetsImages = 'assets/images/';
  static const String assetsAnimations = 'assets/animations/';
  static const String assetsIcons = 'assets/icons/';

  // Image Assets
  static const String imagePlaceholder = '${assetsImages}placeholder.png';
  static const String imageOnboarding1 = '${assetsImages}onboarding_1.png';
  static const String imageOnboarding2 = '${assetsImages}onboarding_2.png';
  static const String imageOnboarding3 = '${assetsImages}onboarding_3.png';
  static const String imageLogo = '${assetsImages}logo.png';
  static const String imageAvatarDefault = '${assetsImages}avatar_default.png';

  // Animation Assets
  static const String animationLoading = '${assetsAnimations}loading.json';
  static const String animationSuccess = '${assetsAnimations}success.json';
  static const String animationError = '${assetsAnimations}error.json';

  // API Endpoints (Placeholder)
  static const String apiBaseUrl = 'https://api.stylesync.app/v1';
  static const String apiAnalyze = '/analyze';
  static const String apiRecommendations = '/recommendations';
  static const String apiProducts = '/products';
  static const String apiUsers = '/users';

  // Local Storage Keys
  static const String keyUserProfile = 'user_profile';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keySearchHistory = 'search_history';
  static const String keyFavorites = 'favorites';
  static const String keySettings = 'settings';

  // Sample Product Images
  static const List<String> sampleProductImages = [
    'https://picsum.photos/seed/stylesync1/800/1000',
    'https://picsum.photos/seed/stylesync2/800/1000',
    'https://picsum.photos/seed/stylesync3/800/1000',
    'https://picsum.photos/seed/stylesync4/800/1000',
    'https://picsum.photos/seed/stylesync5/800/1000',
  ];
}
