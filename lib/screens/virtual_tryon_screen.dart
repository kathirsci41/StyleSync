import 'package:flutter/material.dart';
import '../models/product.dart';

class VirtualTryOnScreen extends StatelessWidget {
  final Product? product;
  final String? userImage;
  final VoidCallback onBack;
  final VoidCallback onProceedToResult;

  const VirtualTryOnScreen({
    Key? key,
    this.product,
    this.userImage,
    required this.onBack,
    required this.onProceedToResult,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Virtual Try-On'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onBack,
        ),
      ),
      body: const Center(
        child: Text('Virtual try-on functionality coming soon'),
      ),
    );
  }
}