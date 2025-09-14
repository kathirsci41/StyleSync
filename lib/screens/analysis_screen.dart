import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../models/product.dart';
import '../utils/colors.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/custom_button.dart';

class AnalysisScreen extends StatelessWidget {
  final String? capturedImage;
  final String? capturedVideo;
  final Function(Product) onProductSelect;
  final Function(Product) onTryOnProduct;
  final VoidCallback onBack;
  final UserProfile userProfile;
  final VoidCallback onAskPeople;

  const AnalysisScreen({
    Key? key,
    this.capturedImage,
    this.capturedVideo,
    required this.onProductSelect,
    required this.onTryOnProduct,
    required this.onBack,
    required this.userProfile,
    required this.onAskPeople,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Analysis'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onBack,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Analysis Results
            CustomCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AI Analysis Complete',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (capturedImage != null)
                      Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          color: AppColors.neutral200,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.image,
                            size: 64,
                            color: AppColors.neutral400,
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        CustomButton(
                          text: 'Ask People',
                          onPressed: onAskPeople,
                          isOutlined: true,
                          width: 120,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: CustomButton(
                            text: 'View Recommendations',
                            onPressed: () {},
                            gradient: AppColors.primaryGradient,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}