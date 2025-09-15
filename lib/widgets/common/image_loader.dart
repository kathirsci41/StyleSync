import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../utils/colors.dart';

class ImageLoader extends StatelessWidget {
  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? overlay;

  const ImageLoader({
    Key? key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.overlay,
  }) : super(key: key);

  String _resolveUrl() {
    if (url == null || url!.trim().isEmpty) {
      return AppConstants.sampleProductImages.first;
    }
    return url!;
  }

  @override
  Widget build(BuildContext context) {
    final resolved = _resolveUrl();
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            resolved,
            width: width,
            height: height,
            fit: fit,
            frameBuilder: (context, child, frame, wasSync) {
              if (frame == null) {
                return _placeholder();
              }
              return child;
            },
            errorBuilder: (context, error, stack) => _errorPlaceholder(),
          ),
          if (overlay != null) Positioned.fill(child: overlay!),
        ],
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.neutral200,
      alignment: Alignment.center,
      child: const SizedBox(
        width: 28,
        height: 28,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  }

  Widget _errorPlaceholder() {
    return Container(
      color: AppColors.neutral100,
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image_outlined,
        color: AppColors.neutral400,
        size: 32,
      ),
    );
  }
}

// Convenience helpers for sample images
String sampleImage(int index) {
  final list = AppConstants.sampleProductImages;
  if (list.isEmpty) return '';
  return list[index % list.length];
}

