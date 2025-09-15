import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/gradient_container.dart';

class VirtualTryOnScreen extends StatefulWidget {
  final Product? selectedProduct;
  final Product? product; // Added to match main.dart
  final String? userImage; // Added to match main.dart
  final VoidCallback? onCapture;
  final VoidCallback? onSaveResult;
  final VoidCallback? onShareResult;
  final Function(Product)? onProductSelect;
  final VoidCallback? onSwitchCamera;
  final VoidCallback? onBack; // Added to match main.dart
  final VoidCallback? onProceedToResult; // Added to match main.dart

  const VirtualTryOnScreen({
    Key? key,
    this.selectedProduct,
    this.product,
    this.userImage,
    this.onCapture,
    this.onSaveResult,
    this.onShareResult,
    this.onProductSelect,
    this.onSwitchCamera,
    this.onBack,
    this.onProceedToResult,
  }) : super(key: key);

  @override
  State<VirtualTryOnScreen> createState() => _VirtualTryOnScreenState();
}

class _VirtualTryOnScreenState extends State<VirtualTryOnScreen>
    with TickerProviderStateMixin {
  late AnimationController _loadingController;
  late AnimationController _overlayController;
  late Animation<double> _fadeAnimation;

  bool _isLoading = false;
  bool _showControls = true;
  bool _isFrontCamera = true;
  String? _selectedSize;
  String? _selectedColor;
  Product? _currentProduct; // added
  late double _initialSheetSize; // added

  // Mock products for try-on
  final List<Product> _tryOnProducts = [
    Product(
      id: '1',
      title: 'Classic Denim Jacket',
      name: 'Classic Denim Jacket',
      brand: 'Urban Style',
      platform: 'Urban Style',
      price: 79.99,
      image: 'https://example.com/jacket1.jpg',
      images: ['https://example.com/jacket1.jpg'],
      platformLogo: 'https://example.com/logo1.jpg',
      rating: 4.5,
      reviews: 128,
      reviewCount: 128,
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Blue', 'Black', 'White'],
      description: 'A timeless denim jacket.',
    ),
    Product(
      id: '2',
      title: 'Vintage T-Shirt',
      name: 'Vintage T-Shirt',
      brand: 'Retro Vibes',
      platform: 'Retro Vibes',
      price: 24.99,
      image: 'https://example.com/tee1.jpg',
      images: ['https://example.com/tee1.jpg'],
      platformLogo: 'https://example.com/logo2.jpg',
      rating: 4.2,
      reviews: 89,
      reviewCount: 89,
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['Black', 'White', 'Gray'],
      description: 'Soft cotton vintage tee.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _currentProduct = widget.selectedProduct ?? widget.product; // initialize
    _initialSheetSize = _currentProduct == null ? 0.35 : 0.2; // more visible if none selected
  }

  void _setupAnimations() {
    _loadingController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _overlayController = AnimationController(
      duration: AppConstants.animationMedium,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _overlayController,
      curve: Curves.easeInOut,
    ));

    _overlayController.forward();
  }

  @override
  void dispose() {
    _loadingController.dispose();
    _overlayController.dispose();
    super.dispose();
  }

  void _startTryOn() {
    setState(() {
      _isLoading = true;
    });
    _loadingController.repeat();

    // Simulate AR processing
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        _loadingController.stop();
      }
    });
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasProduct = _currentProduct != null;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          _buildCameraView(hasProduct),
          if (_isLoading) _buildLoadingOverlay(),
          if (_showControls) _buildControlsOverlay(hasProduct),
          _buildProductDrawer(),
          if (!hasProduct && !_isLoading)
            Positioned.fill(
              child: IgnorePointer(
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primary.withOpacity(0.4)),
                    ),
                    child: const Text(
                      'Select a product from the bottom sheet to start the virtual try-on.\nDrag up the panel below.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 14, height: 1.4),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCameraView(bool hasProduct) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.black,
      child: Stack(
        children: [
          const Center(
            child: Text(
              'AR Try-On View\n(Camera + AR integration required)',
              style: TextStyle(color: Colors.white70, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
          if (!_isLoading && hasProduct) _buildAROverlay(),
          GestureDetector(onTap: _toggleControls, child: Container(color: Colors.transparent)),
        ],
      ),
    );
  }

  Widget _buildAROverlay() {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            child: CustomPaint(
              painter: AROverlayPainter(),
              child: const SizedBox(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.black.withOpacity(0.7),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _loadingController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _loadingController.value * 2 * 3.14159,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.view_in_ar,
                      color: AppColors.textOnPrimary,
                      size: AppConstants.iconSizeLarge,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppConstants.spacing24),
            Text(
              'Processing AR Try-On...',
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.textOnPrimary,
              ),
            ),
            const SizedBox(height: AppConstants.spacing8),
            Text(
              'Mapping the product to your body',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textOnPrimary.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlsOverlay(bool hasProduct) {
    return SafeArea(
      child: Column(
        children: [
          // Top Controls
          Padding(
            padding: const EdgeInsets.all(AppConstants.spacing16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back Button
                _buildControlButton(
                  icon: Icons.arrow_back,
                  onTap: () {
                    if (widget.onBack != null) {
                      widget.onBack!();
                    } else {
                      Navigator.pop(context);
                    }
                  },
                ),

                // Try-On Info
                if (hasProduct)
                  GradientContainer(
                    gradientType: GradientType.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacing16,
                      vertical: AppConstants.spacing8,
                    ),
                    child: const Text(
                      'Try-On Mode',
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  )
                else
                  const SizedBox(),

                // Switch Camera
                _buildControlButton(
                  icon: Icons.flip_camera_ios,
                  onTap: () {
                    setState(() => _isFrontCamera = !_isFrontCamera);
                    widget.onSwitchCamera?.call();
                  },
                ),
              ],
            ),
          ),

          const Spacer(),

          // Bottom Controls
          Padding(
            padding: const EdgeInsets.all(AppConstants.spacing24),
            child: Column(
              children: [
                // Product Info (if selected)
                if (hasProduct) ...[
                  _buildSelectedProductInfo(),
                  const SizedBox(height: AppConstants.spacing24),
                ],

                // Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Capture Button
                    _buildActionButton(
                      icon: Icons.camera_alt,
                      label: 'Capture',
                      onTap: hasProduct ? widget.onCapture : null,
                    ),

                    // Save Button
                    if (!_isLoading)
                      _buildActionButton(
                        icon: Icons.bookmark_border,
                        label: 'Save',
                        onTap: hasProduct ? widget.onSaveResult : null,
                      ),

                    // Share Button
                    if (!_isLoading)
                      _buildActionButton(
                        icon: Icons.share,
                        label: 'Share',
                        onTap: hasProduct ? widget.onShareResult : null,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedProductInfo() {
    final product = _currentProduct!; // safe
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacing16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.neutral200,
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
                child: const Icon(Icons.checkroom, color: AppColors.neutral500),
              ),
              const SizedBox(width: AppConstants.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: AppTextStyles.titleMedium.copyWith(color: AppColors.textOnPrimary),
                    ),
                    Text(
                      product.brand,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textOnPrimary.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: AppTextStyles.titleMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          // Size and Color Selection
          if (product.sizes.isNotEmpty || product.colors.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spacing16),
            Row(
              children: [
                if (product.sizes.isNotEmpty)
                  Expanded(
                    child: _buildQuickSelector(
                      'Size',
                      product.sizes,
                      _selectedSize,
                      (value) => setState(() => _selectedSize = value),
                    ),
                  ),
                if (product.sizes.isNotEmpty && product.colors.isNotEmpty)
                  const SizedBox(width: AppConstants.spacing16),
                if (product.colors.isNotEmpty)
                  Expanded(
                    child: _buildQuickSelector(
                      'Color',
                      product.colors,
                      _selectedColor,
                      (value) => setState(() => _selectedColor = value),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQuickSelector(
    String label,
    List<String> options,
    String? selected,
    Function(String) onSelect,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: AppColors.textOnPrimary.withOpacity(0.8),
          ),
        ),
        const SizedBox(height: AppConstants.spacing8),
        SizedBox(
          height: 32,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              final isSelected = option == selected;
              return GestureDetector(
                onTap: () => onSelect(option),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacing12,
                    vertical: AppConstants.spacing4,
                  ),
                  margin: const EdgeInsets.only(right: AppConstants.spacing8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.textOnPrimary.withOpacity(0.3),
                    ),
                    borderRadius: BorderRadius.circular(AppConstants.radiusRound),
                  ),
                  child: Text(
                    option,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: isSelected ? AppColors.textOnPrimary : AppColors.textOnPrimary.withOpacity(0.8),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductDrawer() {
    return DraggableScrollableSheet(
      initialChildSize: _initialSheetSize,
      minChildSize: 0.1,
      maxChildSize: 0.65,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppConstants.radiusXLarge),
              topRight: Radius.circular(AppConstants.radiusXLarge),
            ),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: AppConstants.spacing12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.neutral300,
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.all(AppConstants.spacing16),
                child: Text(
                  'Try On Products',
                  style: AppTextStyles.headlineSmall,
                ),
              ),

              // Products List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing16),
                  itemCount: _tryOnProducts.length,
                  itemBuilder: (context, index) {
                    final product = _tryOnProducts[index];
                    final isSelected = _currentProduct?.id == product.id;
                    return Container(
                      margin: const EdgeInsets.only(bottom: AppConstants.spacing12),
                      child: CustomCard(
                        onTap: () {
                          setState(() {
                            _currentProduct = product;
                            _selectedSize = null;
                            _selectedColor = null;
                          });
                          widget.onProductSelect?.call(product);
                          _startTryOn();
                        },
                        isSelected: isSelected,
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppColors.neutral100,
                                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                              ),
                              child: const Icon(Icons.checkroom, color: AppColors.neutral400),
                            ),
                            const SizedBox(width: AppConstants.spacing12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(product.name, style: AppTextStyles.titleMedium),
                                  Text(
                                    product.brand,
                                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.6),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: AppColors.textOnPrimary,
          size: AppConstants.iconSizeMedium,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: AppColors.textOnPrimary,
              size: AppConstants.iconSizeMedium,
            ),
          ),
          const SizedBox(height: AppConstants.spacing8),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textOnPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for AR overlay elements
class AROverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withOpacity(0.3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw AR anchor points
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // Body outline guide
    final bodyPath = Path();
    bodyPath.moveTo(centerX, centerY - 100);
    bodyPath.lineTo(centerX - 50, centerY - 50);
    bodyPath.lineTo(centerX - 60, centerY + 50);
    bodyPath.lineTo(centerX + 60, centerY + 50);
    bodyPath.lineTo(centerX + 50, centerY - 50);
    bodyPath.close();

    canvas.drawPath(bodyPath, paint);

    // AR tracking points
    final pointPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    final points = [
      Offset(centerX, centerY - 100),
      Offset(centerX - 50, centerY - 50),
      Offset(centerX + 50, centerY - 50),
      Offset(centerX, centerY + 50),
    ];

    for (final point in points) {
      canvas.drawCircle(point, 4, pointPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
