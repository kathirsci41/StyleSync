import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final Color? backgroundColor;

  const CustomCard({
    Key? key,
    required this.child,
    this.onTap,
    this.margin,
    this.padding,
    this.width,
    this.height,
    this.borderRadius,
    this.boxShadow,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      child: Material(
        color: backgroundColor ?? Colors.white,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        elevation: 0,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius ?? BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: borderRadius ?? BorderRadius.circular(12),
              boxShadow: boxShadow ?? [AppColors.cardShadow],
            ),
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}