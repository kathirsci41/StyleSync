import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/gradient_container.dart';

class AnalysisScreen extends StatefulWidget {
  final String? imageUrl;
  final String? capturedImage; // Added to match main.dart
  final String? capturedVideo; // Added to match main.dart
  final VoidCallback? onRetake;
  final VoidCallback? onSaveAnalysis;
  final Function(Product)? onProductSelect;
  final Function(Product)? onTryOnProduct; // Added to match main.dart
  final VoidCallback? onViewRecommendations;
  final VoidCallback? onBack; // Added to match main.dart
  final dynamic userProfile; // Added to match main.dart
  final VoidCallback? onAskPeople; // Added to match main.dart

  const AnalysisScreen({
    Key? key,
    this.imageUrl,
    this.capturedImage,
    this.capturedVideo,
    this.onRetake,
    this.onSaveAnalysis,
    this.onProductSelect,
    this.onTryOnProduct,
    this.onViewRecommendations,
    this.onBack,
    this.userProfile,
    this.onAskPeople,
  }) : super(key: key);

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen>
    with TickerProviderStateMixin {
  late AnimationController _loadingController;
  late AnimationController _resultController;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _slideUpAnimation;

  bool _isAnalyzing = true;
  bool _showResults = false;

  // Mock analysis results
  final List<String> _detectedItems = [
    'Blue Denim Jacket',
    'White Cotton T-Shirt',
    'Black Skinny Jeans',
    'White Sneakers',
  ];

  final List<String> _styleCategories = [
    'Casual',
    'Street Style',
    'Modern',
  ];

  final Map<String, double> _colorAnalysis = {
    'Blue': 0.4,
    'White': 0.3,
    'Black': 0.2,
    'Gray': 0.1,
  };

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startAnalysis();
  }

  void _setupAnimations() {
    _loadingController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _resultController = AnimationController(
      duration: AppConstants.animationSlow,
      vsync: this,
    );

    _fadeInAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _resultController,
      curve: Curves.easeOut,
    ));

    _slideUpAnimation = Tween<double>(
      begin: 50.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _resultController,
      curve: Curves.easeOutCubic,
    ));
  }

  void _startAnalysis() {
    _loadingController.repeat();

    // Simulate analysis delay
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _showResults = true;
        });
        _loadingController.stop();
        _resultController.forward();
      }
    });
  }

  @override
  void dispose() {
    _loadingController.dispose();
    _resultController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Style Analysis',
          style: AppTextStyles.headlineSmall,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (_showResults)
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () {
                // Share analysis results
              },
            ),
        ],
      ),
      body: _isAnalyzing ? _buildLoadingView() : _buildResultsView(),
    );
  }

  Widget _buildLoadingView() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.spacing24),
      child: Column(
        children: [
          // Image Preview
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                color: AppColors.neutral100,
              ),
              child: widget.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                      child: Image.network(
                        widget.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.image,
                              size: AppConstants.iconSizeXLarge,
                              color: AppColors.neutral400,
                            ),
                          );
                        },
                      ),
                    )
                  : const Center(
                      child: Icon(
                        Icons.image,
                        size: AppConstants.iconSizeXLarge,
                        color: AppColors.neutral400,
                      ),
                    ),
            ),
          ),

          const SizedBox(height: AppConstants.spacing32),

          // Loading Animation
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedBuilder(
                  animation: _loadingController,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _loadingController.value * 2 * 3.14159,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: AppColors.textOnPrimary,
                          size: AppConstants.iconSizeLarge,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppConstants.spacing24),
                Text(
                  'Analyzing your style...',
                  style: AppTextStyles.headlineSmall,
                ),
                const SizedBox(height: AppConstants.spacing8),
                Text(
                  'Our AI is identifying clothing items, colors, and style patterns',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsView() {
    return AnimatedBuilder(
      animation: _resultController,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeInAnimation.value,
          child: Transform.translate(
            offset: Offset(0, _slideUpAnimation.value),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.spacing16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Analysis Summary
                  _buildAnalysisSummary(),
                  const SizedBox(height: AppConstants.spacing24),

                  // Detected Items
                  _buildDetectedItems(),
                  const SizedBox(height: AppConstants.spacing24),

                  // Style Categories
                  _buildStyleCategories(),
                  const SizedBox(height: AppConstants.spacing24),

                  // Color Analysis
                  _buildColorAnalysis(),
                  const SizedBox(height: AppConstants.spacing24),

                  // Recommendations
                  _buildRecommendations(),
                  const SizedBox(height: AppConstants.spacing32),

                  // Action Buttons
                  _buildActionButtons(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnalysisSummary() {
    return GradientContainer(
      gradientType: GradientType.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome,
                color: AppColors.textOnPrimary,
                size: AppConstants.iconSizeMedium,
              ),
              const SizedBox(width: AppConstants.spacing8),
              Text(
                'Analysis Complete',
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.textOnPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spacing12),
          Text(
            'Your outfit has a modern casual style with a balanced color palette. Perfect for everyday wear!',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textOnPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetectedItems() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detected Items',
          style: AppTextStyles.headlineMedium,
        ),
        const SizedBox(height: AppConstants.spacing12),
        ...List.generate(_detectedItems.length, (index) {
          return Container(
            margin: const EdgeInsets.only(bottom: AppConstants.spacing8),
            child: CustomCard(
              padding: const EdgeInsets.all(AppConstants.spacing12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                    ),
                    child: const Icon(
                      Icons.checkroom,
                      color: AppColors.primary,
                      size: AppConstants.iconSizeSmall,
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacing12),
                  Expanded(
                    child: Text(
                      _detectedItems[index],
                      style: AppTextStyles.bodyMedium,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: AppConstants.iconSizeSmall,
                    color: AppColors.neutral400,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildStyleCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Style Categories',
          style: AppTextStyles.headlineMedium,
        ),
        const SizedBox(height: AppConstants.spacing12),
        Wrap(
          spacing: AppConstants.spacing8,
          runSpacing: AppConstants.spacing8,
          children: _styleCategories.map((category) {
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacing16,
                vertical: AppConstants.spacing8,
              ),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusRound),
                border: Border.all(color: AppColors.accent),
              ),
              child: Text(
                category,
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.accent,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildColorAnalysis() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Color Analysis',
          style: AppTextStyles.headlineMedium,
        ),
        const SizedBox(height: AppConstants.spacing12),
        CustomCard(
          child: Column(
            children: _colorAnalysis.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing8),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: _getColorFromName(entry.key),
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacing12),
                    Expanded(
                      child: Text(
                        entry.key,
                        style: AppTextStyles.bodyMedium,
                      ),
                    ),
                    Text(
                      '${(entry.value * 100).toInt()}%',
                      style: AppTextStyles.labelMedium,
                    ),
                    const SizedBox(width: AppConstants.spacing8),
                    Expanded(
                      flex: 2,
                      child: LinearProgressIndicator(
                        value: entry.value,
                        backgroundColor: AppColors.neutral200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _getColorFromName(entry.key),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendations() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Style Recommendations',
          style: AppTextStyles.headlineMedium,
        ),
        const SizedBox(height: AppConstants.spacing12),
        CustomCard(
          child: Column(
            children: [
              _buildRecommendationItem(
                icon: Icons.add_circle_outline,
                title: 'Add a Statement Accessory',
                description: 'A colorful scarf or bold jewelry would complement this look',
              ),
              const Divider(),
              _buildRecommendationItem(
                icon: Icons.palette,
                title: 'Try Different Colors',
                description: 'Consider earth tones or pastels for variety',
              ),
              const Divider(),
              _buildRecommendationItem(
                icon: Icons.style,
                title: 'Mix Textures',
                description: 'Add a knit sweater or leather jacket for depth',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendationItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing8),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: AppConstants.iconSizeMedium,
          ),
          const SizedBox(width: AppConstants.spacing12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.titleMedium,
                ),
                const SizedBox(height: AppConstants.spacing4),
                Text(
                  description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        CustomButton(
          text: 'View Similar Products',
          onPressed: widget.onViewRecommendations,
          size: ButtonSize.large,
          icon: const Icon(Icons.shopping_bag_outlined, size: AppConstants.iconSizeSmall),
        ),
        const SizedBox(height: AppConstants.spacing12),
        Row(
          children: [
            Expanded(
              child: CustomButton(
                text: 'Retake Photo',
                variant: ButtonVariant.outline,
                onPressed: widget.onRetake,
                icon: const Icon(Icons.camera_alt, size: AppConstants.iconSizeSmall),
              ),
            ),
            const SizedBox(width: AppConstants.spacing12),
            Expanded(
              child: CustomButton(
                text: 'Save Analysis',
                variant: ButtonVariant.secondary,
                onPressed: widget.onSaveAnalysis,
                icon: const Icon(Icons.bookmark_border, size: AppConstants.iconSizeSmall),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'blue':
        return Colors.blue;
      case 'white':
        return Colors.grey[300]!;
      case 'black':
        return Colors.black;
      case 'gray':
      case 'grey':
        return Colors.grey;
      default:
        return AppColors.neutral400;
    }
  }
}
