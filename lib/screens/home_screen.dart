import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/user_profile.dart';
import '../models/product.dart';
import '../utils/colors.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/gradient_container.dart';
import '../constants/app_gradients.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onStartCapture;
  final Function(Product) onProductSelect;
  final VoidCallback onSearch;
  final UserProfile userProfile;
  final VoidCallback? onViewSocialFeed;

  const HomeScreen({
    Key? key,
    required this.onStartCapture,
    required this.onProductSelect,
    required this.onSearch,
    required this.userProfile,
    this.onViewSocialFeed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildAIInsightsCard(),
              if (onViewSocialFeed != null) _buildSocialFeedCard(),
              // TODO: implement or remove the following methods
              // _buildHeroSection(context),
              // _buildTrendingStyles(),
              // _buildQuickActions(context),
              // _buildAIRecommendations(),
              const SizedBox(height: 100), // Bottom padding for navigation
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          GradientContainer(
            gradientType: GradientType.custom,
            customColors: const [AppColors.primary, AppColors.secondary],
            width: 32,
            height: 32,
            borderRadius: BorderRadius.circular(8),
            child: const Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'StyleSync AI',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.neutral900,
                  ),
                ),
                Text(
                  'Hello, ${userProfile.name.split(' ')[0]}!',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.neutral600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onSearch,
            icon: const Icon(
              Icons.search,
              color: AppColors.neutral600,
            ),
          ),
          Stack(
            children: [
              const Icon(
                Icons.notifications_outlined,
                color: AppColors.neutral600,
                size: 24,
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppGradients.gradientStart.colors.first,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          CircleAvatar(
            radius: 16,
            backgroundImage: CachedNetworkImageProvider(userProfile.avatar),
          ),
        ],
      ),
    );
  }

  Widget _buildAIInsightsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: CustomCard(
        margin: const EdgeInsets.only(bottom: 16),
        child: Container(
          decoration: BoxDecoration(
            gradient: AppGradients.cardGradient,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.2),
              width: 1,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Style Profile',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.neutral900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${userProfile.bodyType} • ${userProfile.skinTone}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.neutral600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: userProfile.stylePreferences
                          .take(2)
                          .map((style) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.neutral300,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          style,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.neutral600,
                          ),
                        ),
                      ))
                          .toList(),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'AI Ready',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.neutral600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialFeedCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: CustomCard(
        margin: const EdgeInsets.only(bottom: 16),
        onTap: onViewSocialFeed,
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0x1AF59E0B),
                Color(0x1A2563EB),
              ],
            ),
            borderRadius: BorderRadius.circular(12), // ✅ fixed
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: const [
              Icon(
                Icons.people_alt_outlined,
                color: AppColors.primary,
              ),
              SizedBox(width: 12),
              Text(
                "View Social Feed",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.neutral900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}