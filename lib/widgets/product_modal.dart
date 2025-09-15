import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import 'common/custom_button.dart';
import 'common/custom_card.dart';
import 'common/gradient_container.dart';

class ProductModal extends StatefulWidget {
  final Product product;
  final VoidCallback? onAddToCart;
  final VoidCallback? onTryOn;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onClose;
  final bool isFavorite;
  final dynamic userProfile; // Added to match main.dart

  const ProductModal({
    Key? key,
    required this.product,
    this.onAddToCart,
    this.onTryOn,
    this.onFavoriteToggle,
    this.onClose,
    this.isFavorite = false,
    this.userProfile,
  }) : super(key: key);

  @override
  State<ProductModal> createState() => _ProductModalState();
}

class _ProductModalState extends State<ProductModal>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;
  int _selectedImageIndex = 0;
  String? _selectedSize;
  String? _selectedColor;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.animationMedium,
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _closeModal() {
    _animationController.reverse().then((_) {
      widget.onClose?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Material(
          color: Colors.black.withOpacity(0.5 * _fadeAnimation.value),
          child: GestureDetector(
            onTap: _closeModal,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              alignment: Alignment.bottomCenter,
              child: GestureDetector(
                onTap: () {}, // Prevent closing when tapping the modal content
                child: Transform.translate(
                  offset: Offset(0, MediaQuery.of(context).size.height * _slideAnimation.value),
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.85,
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Product Details',
                                style: AppTextStyles.headlineMedium,
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: widget.onFavoriteToggle,
                                    icon: Icon(
                                      widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                                      color: widget.isFavorite ? AppColors.error : AppColors.neutral600,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: _closeModal,
                                    icon: const Icon(Icons.close),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Content
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.spacing16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Product Images
                                _buildImageCarousel(),
                                const SizedBox(height: AppConstants.spacing24),

                                // Product Info
                                _buildProductInfo(),
                                const SizedBox(height: AppConstants.spacing24),

                                // Size Selection
                                if (widget.product.sizes.isNotEmpty) ...[
                                  _buildSizeSelection(),
                                  const SizedBox(height: AppConstants.spacing24),
                                ],

                                // Color Selection
                                if (widget.product.colors.isNotEmpty) ...[
                                  _buildColorSelection(),
                                  const SizedBox(height: AppConstants.spacing24),
                                ],

                                // Description
                                _buildDescription(),
                                const SizedBox(height: AppConstants.spacing32),
                              ],
                            ),
                          ),
                        ),

                        // Bottom Actions
                        _buildBottomActions(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageCarousel() {
    return Column(
      children: [
        // Main Image
        Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
            color: AppColors.neutral100,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
            child: Image.network(
              widget.product.images[_selectedImageIndex],
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    color: AppColors.neutral400,
                    size: AppConstants.iconSizeLarge,
                  ),
                );
              },
            ),
          ),
        ),

        // Image Thumbnails
        if (widget.product.images.length > 1) ...[
          const SizedBox(height: AppConstants.spacing16),
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.product.images.length,
              itemBuilder: (context, index) {
                final isSelected = index == _selectedImageIndex;
                return GestureDetector(
                  onTap: () => setState(() => _selectedImageIndex = index),
                  child: Container(
                    width: 60,
                    height: 60,
                    margin: EdgeInsets.only(
                      right: index < widget.product.images.length - 1
                          ? AppConstants.spacing8 : 0,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                      border: Border.all(
                        color: isSelected ? AppColors.primary : AppColors.border,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                      child: Image.network(
                        widget.product.images[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildProductInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.product.brand,
          style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppConstants.spacing4),
        Text(
          widget.product.name,
          style: AppTextStyles.headlineMedium,
        ),
        const SizedBox(height: AppConstants.spacing8),
        Row(
          children: [
            Text(
              '\$${widget.product.price.toStringAsFixed(2)}',
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (widget.product.originalPrice != null) ...[
              const SizedBox(width: AppConstants.spacing8),
              Text(
                '\$${widget.product.originalPrice!.toStringAsFixed(2)}',
                style: AppTextStyles.bodyMedium.copyWith(
                  decoration: TextDecoration.lineThrough,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppConstants.spacing8),
        Row(
          children: [
            Icon(
              Icons.star,
              color: AppColors.warning,
              size: AppConstants.iconSizeSmall,
            ),
            const SizedBox(width: AppConstants.spacing4),
            Text(
              '${widget.product.rating}',
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(width: AppConstants.spacing4),
            Text(
              '(${widget.product.reviewCount} reviews)',
              style: AppTextStyles.bodySmall,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSizeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Size',
          style: AppTextStyles.titleMedium,
        ),
        const SizedBox(height: AppConstants.spacing12),
        Wrap(
          spacing: AppConstants.spacing8,
          children: widget.product.sizes.map((size) {
            final isSelected = size == _selectedSize;
            return GestureDetector(
              onTap: () => setState(() => _selectedSize = size),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacing16,
                  vertical: AppConstants.spacing8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                  ),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
                child: Text(
                  size,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isSelected ? AppColors.textOnPrimary : AppColors.textPrimary,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildColorSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Color',
          style: AppTextStyles.titleMedium,
        ),
        const SizedBox(height: AppConstants.spacing12),
        Wrap(
          spacing: AppConstants.spacing8,
          children: widget.product.colors.map((color) {
            final isSelected = color == _selectedColor;
            return GestureDetector(
              onTap: () => setState(() => _selectedColor = color),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _getColorFromName(color),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 3 : 1,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: AppTextStyles.titleMedium,
        ),
        const SizedBox(height: AppConstants.spacing12),
        Text(
          widget.product.description,
          style: AppTextStyles.bodyMedium,
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacing16),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          top: BorderSide(color: AppColors.border),
        ),
      ),
      child: Row(
        children: [
          if (widget.onTryOn != null) ...[
            Expanded(
              child: CustomButton(
                text: AppConstants.buttonTryOn,
                variant: ButtonVariant.outline,
                onPressed: widget.onTryOn,
                icon: const Icon(Icons.view_in_ar, size: AppConstants.iconSizeSmall),
              ),
            ),
            const SizedBox(width: AppConstants.spacing12),
          ],
          Expanded(
            child: CustomButton(
              text: AppConstants.buttonAddToCart,
              onPressed: widget.onAddToCart,
              icon: const Icon(Icons.shopping_bag_outlined, size: AppConstants.iconSizeSmall),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      case 'purple':
        return Colors.purple;
      case 'orange':
        return Colors.orange;
      case 'pink':
        return Colors.pink;
      case 'brown':
        return Colors.brown;
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'grey':
      case 'gray':
        return Colors.grey;
      default:
        return AppColors.neutral400;
    }
  }
}
