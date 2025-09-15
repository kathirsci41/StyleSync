import 'dart:ui';
import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';

enum GradientType { primary, secondary, accent, custom }

class GradientContainer extends StatelessWidget {
  final Widget child;
  final GradientType gradientType;
  final List<Color>? customColors;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;
  final List<double>? stops;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;

  const GradientContainer({
    Key? key,
    required this.child,
    this.gradientType = GradientType.primary,
    this.customColors,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
    this.stops,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.borderRadius,
    this.border,
    this.boxShadow,
  }) : super(key: key);

  LinearGradient get _gradient {
    List<Color> colors;

    switch (gradientType) {
      case GradientType.primary:
        colors = [AppColors.primary, AppColors.primaryLight];
        break;
      case GradientType.secondary:
        colors = [AppColors.secondary, AppColors.secondaryLight];
        break;
      case GradientType.accent:
        colors = [AppColors.accent, AppColors.accentLight];
        break;
      case GradientType.custom:
        colors = customColors ?? [AppColors.primary, AppColors.primaryLight];
        break;
    }

    return LinearGradient(
      colors: colors,
      begin: begin,
      end: end,
      stops: stops,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        gradient: _gradient,
        borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.radiusLarge),
        border: border,
        boxShadow: boxShadow,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppConstants.spacing16),
        child: child,
      ),
    );
  }
}
