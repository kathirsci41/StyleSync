import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/gradient_container.dart';

class OnboardingFlow extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingFlow({
    Key? key,
    required this.onComplete,
  }) : super(key: key);

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  int currentStep = 0;
  final PageController pageController = PageController();

  final List<OnboardingStep> steps = [
    OnboardingStep(
      title: 'Welcome to StyleSync AI',
      subtitle: 'Your personal AI fashion stylist',
      description:
      'Discover perfect outfit combinations tailored to your style, body type, and the latest trends.',
      icon: Icons.auto_awesome,
      gradient: const LinearGradient(
        colors: [AppColors.primary, AppColors.secondary],
      ),
    ),
    OnboardingStep(
      title: 'Camera Access',
      subtitle: 'Let us see your style',
      description:
      'We\'ll use your camera to analyze your appearance and recommend the perfect outfits for any occasion.',
      icon: Icons.camera_alt,
      gradient: const LinearGradient(
        colors: [AppColors.secondary, AppColors.success],
      ),
    ),
    OnboardingStep(
      title: 'AI-Powered Recommendations',
      subtitle: 'Smart shopping made simple',
      description:
      'Get personalized recommendations from top platforms like Amazon, Flipkart, and Meesho, all in one place.',
      icon: Icons.auto_awesome,
      gradient: const LinearGradient(
        colors: [AppColors.success, AppColors.primary],
      ),
    ),
  ];

  void handleNext() {
    if (currentStep < steps.length - 1) {
      setState(() {
        currentStep++;
      });
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onComplete();
    }
  }

  void handleSkip() {
    widget.onComplete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: handleSkip,
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColors.neutral500,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),

            // Content
            Expanded(
              child: PageView.builder(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentStep = index;
                  });
                },
                itemCount: steps.length,
                itemBuilder: (context, index) {
                  return _buildOnboardingPage(steps[index]);
                },
              ),
            ),

            // Bottom navigation
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Progress indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      steps.length,
                          (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: index == currentStep
                              ? AppColors.primary
                              : index < currentStep
                              ? AppColors.success
                              : AppColors.neutral200,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Next button
                  CustomButton(
                    text: currentStep == steps.length - 1 ? 'Get Started' : 'Continue',
                    onPressed: handleNext,
                    width: double.infinity,
                    size: ButtonSize.large,
                    icon: const Icon(
                      Icons.chevron_right,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingStep step) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GradientContainer(
            gradientType: GradientType.custom,
            customColors: [step.gradient.colors.first, step.gradient.colors.last],
            width: 200,
            height: 200,
            borderRadius: BorderRadius.circular(24),
            child: Center(
              child: step.icon == Icons.auto_awesome && currentStep == 2
                  ? _buildGridIllustration()
                  : Icon(
                step.icon,
                size: 96,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 48),

          // Title
          Text(
            step.title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.neutral900,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // Subtitle
          Text(
            step.subtitle,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // Description
          Text(
            step.description,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.neutral600,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildGridIllustration() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: GridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(
          4,
              (index) => Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

class OnboardingStep {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Gradient gradient;

  OnboardingStep({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.gradient,
  });
}