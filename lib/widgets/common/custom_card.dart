import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../utils/text_styles.dart';
import '../../widgets/common/image_loader.dart';

enum CardVariant { elevated, outlined, filled, ghost }

class CustomCard extends StatefulWidget {
  final Widget child;
  final CardVariant variant;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final double? borderRadius;
  final bool showShadow;
  final bool isSelected;
  final Widget? leading;
  final Widget? trailing;

  const CustomCard({
    Key? key,
    required this.child,
    this.variant = CardVariant.elevated,
    this.onTap,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.backgroundColor,
    this.borderRadius,
    this.showShadow = true,
    this.isSelected = false,
    this.leading,
    this.trailing,
  }) : super(key: key);

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.animationFast,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.98,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Color get _backgroundColor {
    if (widget.backgroundColor != null) return widget.backgroundColor!;
    if (widget.isSelected) return AppColors.primary.withOpacity(0.1);

    switch (widget.variant) {
      case CardVariant.elevated:
      case CardVariant.outlined:
        return AppColors.background;
      case CardVariant.filled:
        return AppColors.surface;
      case CardVariant.ghost:
        return Colors.transparent;
    }
  }

  List<BoxShadow>? get _boxShadow {
    if (!widget.showShadow) return null;

    switch (widget.variant) {
      case CardVariant.elevated:
        return [
          BoxShadow(
            color: AppColors.neutral900.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: AppColors.neutral900.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ];
      case CardVariant.outlined:
      case CardVariant.filled:
      case CardVariant.ghost:
        return null;
    }
  }

  Border? get _border {
    if (widget.isSelected) {
      return Border.all(
        color: AppColors.primary,
        width: 2,
      );
    }

    switch (widget.variant) {
      case CardVariant.outlined:
        return Border.all(
          color: AppColors.border,
          width: 1,
        );
      case CardVariant.elevated:
      case CardVariant.filled:
      case CardVariant.ghost:
        return null;
    }
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onTap != null) {
      setState(() => _isPressed = true);
      _animationController.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (widget.onTap != null) {
      setState(() => _isPressed = false);
      _animationController.reverse();
    }
  }

  void _handleTapCancel() {
    if (widget.onTap != null) {
      setState(() => _isPressed = false);
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.onTap != null ? _scaleAnimation.value : 1.0,
          child: Container(
            width: widget.width,
            height: widget.height,
            margin: widget.margin,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.onTap,
                onTapDown: _handleTapDown,
                onTapUp: _handleTapUp,
                onTapCancel: _handleTapCancel,
                borderRadius: BorderRadius.circular(
                  widget.borderRadius ?? AppConstants.radiusLarge,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: _backgroundColor,
                    border: _border,
                    borderRadius: BorderRadius.circular(
                      widget.borderRadius ?? AppConstants.radiusLarge,
                    ),
                    boxShadow: _boxShadow,
                  ),
                  padding: widget.padding ?? const EdgeInsets.all(AppConstants.spacing16),
                  child: Row(
                    children: [
                      if (widget.leading != null) ...[
                        widget.leading!,
                        const SizedBox(width: AppConstants.spacing12),
                      ],
                      Expanded(child: widget.child),
                      if (widget.trailing != null) ...[
                        const SizedBox(width: AppConstants.spacing12),
                        widget.trailing!,
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Product Card specific implementation
class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String brand;
  final String price;
  final String? originalPrice;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;
  final double? aspectRatio;

  const ProductCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.brand,
    required this.price,
    this.originalPrice,
    this.isFavorite = false,
    this.onTap,
    this.onFavoriteToggle,
    this.aspectRatio,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppConstants.radiusLarge),
                  topRight: Radius.circular(AppConstants.radiusLarge),
                ),
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(AppConstants.radiusLarge),
                      topRight: Radius.circular(AppConstants.radiusLarge),
                    ),
                    child: ImageLoader(
                      url: imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: AppConstants.spacing8,
                    right: AppConstants.spacing8,
                    child: GestureDetector(
                      onTap: onFavoriteToggle,
                      child: Container(
                        padding: const EdgeInsets.all(AppConstants.spacing8),
                        decoration: BoxDecoration(
                          color: AppColors.background.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? AppColors.error : AppColors.neutral600,
                          size: AppConstants.iconSizeSmall,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Product Details
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacing12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    brand,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppConstants.spacing4),
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Text(
                        price,
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (originalPrice != null) ...[
                        const SizedBox(width: AppConstants.spacing8),
                        Text(
                          originalPrice!,
                          style: AppTextStyles.bodySmall.copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
