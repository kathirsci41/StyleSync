import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/gradient_container.dart';

enum ProcessingStatus { uploading, analyzing, extractingFrames, complete, failed }

class VideoProcessingScreen extends StatefulWidget {
  final String? videoPath;
  final String? videoData; // Added to match main.dart
  final VoidCallback? onRetake;
  final VoidCallback? onSaveResults;
  final VoidCallback? onViewAnalysis;
  final VoidCallback? onComplete; // Added to match main.dart
  final VoidCallback? onBack; // Added to match main.dart
  final Function(List<String>)? onFramesExtracted;

  const VideoProcessingScreen({
    Key? key,
    this.videoPath,
    this.videoData,
    this.onRetake,
    this.onSaveResults,
    this.onViewAnalysis,
    this.onComplete,
    this.onBack,
    this.onFramesExtracted,
  }) : super(key: key);

  @override
  State<VideoProcessingScreen> createState() => _VideoProcessingScreenState();
}

class _VideoProcessingScreenState extends State<VideoProcessingScreen>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _pulseController;
  late Animation<double> _progressAnimation;
  late Animation<double> _pulseAnimation;

  ProcessingStatus _currentStatus = ProcessingStatus.uploading;
  double _progress = 0.0;
  List<String> _extractedFrames = [];
  String _statusMessage = '';

  // Mock processing steps
  final List<Map<String, dynamic>> _processingSteps = [
    {
      'status': ProcessingStatus.uploading,
      'title': 'Uploading Video',
      'description': 'Securely uploading your style video',
      'icon': Icons.cloud_upload,
      'duration': 2,
    },
    {
      'status': ProcessingStatus.analyzing,
      'title': 'Analyzing Content',
      'description': 'AI is analyzing your outfit and style',
      'icon': Icons.auto_awesome,
      'duration': 3,
    },
    {
      'status': ProcessingStatus.extractingFrames,
      'title': 'Extracting Key Frames',
      'description': 'Finding the best outfit shots',
      'icon': Icons.photo_library,
      'duration': 2,
    },
    {
      'status': ProcessingStatus.complete,
      'title': 'Processing Complete',
      'description': 'Your style analysis is ready!',
      'icon': Icons.check_circle,
      'duration': 0,
    },
  ];

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startProcessing();
  }

  void _setupAnimations() {
    _progressController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _progressController.addListener(() {
      setState(() {
        _progress = _progressAnimation.value;
        _updateCurrentStatus();
      });
    });

    _pulseController.repeat(reverse: true);
  }

  void _startProcessing() {
    _progressController.forward();
  }

  void _updateCurrentStatus() {
    double cumulativeProgress = 0.0;

    for (int i = 0; i < _processingSteps.length; i++) {
      final step = _processingSteps[i];
      final stepProgress = step['duration'] / 7.0; // Total duration is 7 seconds

      if (_progress <= cumulativeProgress + stepProgress) {
        if (_currentStatus != step['status']) {
          setState(() {
            _currentStatus = step['status'];
            _statusMessage = step['description'];
          });

          // Mock frame extraction
          if (_currentStatus == ProcessingStatus.extractingFrames) {
            _simulateFrameExtraction();
          }
        }
        break;
      }
      cumulativeProgress += stepProgress;
    }
  }

  void _simulateFrameExtraction() {
    // Simulate extracting frames over time
    final frames = [
      'frame_001.jpg',
      'frame_002.jpg',
      'frame_003.jpg',
      'frame_004.jpg',
      'frame_005.jpg',
    ];

    for (int i = 0; i < frames.length; i++) {
      Future.delayed(Duration(milliseconds: 300 * i), () {
        if (mounted) {
          setState(() {
            _extractedFrames.add(frames[i]);
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Processing Video',
          style: AppTextStyles.headlineSmall,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: _currentStatus == ProcessingStatus.complete
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              )
            : null,
      ),
      body: _currentStatus == ProcessingStatus.complete
          ? _buildCompleteView()
          : _buildProcessingView(),
    );
  }

  Widget _buildProcessingView() {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacing24),
      child: Column(
        children: [
          // Video Preview
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              ),
              child: Stack(
                children: [
                  // Video placeholder
                  const Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      color: Colors.white,
                      size: AppConstants.iconSizeXLarge,
                    ),
                  ),

                  // Processing overlay
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                          Colors.black.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),

                  // Processing indicator
                  Center(
                    child: AnimatedBuilder(
                      animation: _pulseAnimation,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _pulseAnimation.value,
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _getCurrentStepIcon(),
                              color: AppColors.textOnPrimary,
                              size: AppConstants.iconSizeLarge,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spacing32),

          // Processing Status
          Expanded(
            flex: 1,
            child: Column(
              children: [
                // Current Step Info
                Text(
                  _getCurrentStepTitle(),
                  style: AppTextStyles.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.spacing8),
                Text(
                  _statusMessage,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: AppConstants.spacing32),

                // Progress Bar
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Progress',
                          style: AppTextStyles.labelMedium,
                        ),
                        Text(
                          '${(_progress * 100).toInt()}%',
                          style: AppTextStyles.labelMedium.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacing8),
                    LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: AppColors.neutral200,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                      minHeight: 6,
                    ),
                  ],
                ),

                const SizedBox(height: AppConstants.spacing32),

                // Processing Steps
                _buildProcessingSteps(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessingSteps() {
    return Column(
      children: _processingSteps.map((step) {
        final isActive = step['status'] == _currentStatus;
        final isCompleted = _processingSteps.indexOf(step) <
            _processingSteps.indexWhere((s) => s['status'] == _currentStatus);

        return Container(
          margin: const EdgeInsets.only(bottom: AppConstants.spacing12),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppColors.success
                      : isActive
                          ? AppColors.primary
                          : AppColors.neutral200,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isCompleted
                      ? Icons.check
                      : step['icon'],
                  color: isCompleted || isActive
                      ? AppColors.textOnPrimary
                      : AppColors.neutral500,
                  size: AppConstants.iconSizeSmall,
                ),
              ),
              const SizedBox(width: AppConstants.spacing12),
              Expanded(
                child: Text(
                  step['title'],
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isActive
                        ? AppColors.primary
                        : isCompleted
                            ? AppColors.success
                            : AppColors.textSecondary,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCompleteView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Success Header
          GradientContainer(
            gradientType: GradientType.accent,
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle,
                  color: AppColors.textOnPrimary,
                  size: AppConstants.iconSizeLarge,
                ),
                const SizedBox(width: AppConstants.spacing16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Processing Complete!',
                        style: AppTextStyles.headlineSmall.copyWith(
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                      Text(
                        'Your video has been successfully analyzed',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppConstants.spacing24),

          // Extracted Frames
          if (_extractedFrames.isNotEmpty) ...[
            Text(
              'Key Frames Extracted',
              style: AppTextStyles.headlineMedium,
            ),
            const SizedBox(height: AppConstants.spacing12),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _extractedFrames.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 90,
                    height: 120,
                    margin: const EdgeInsets.only(right: AppConstants.spacing12),
                    decoration: BoxDecoration(
                      color: AppColors.neutral100,
                      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.neutral200,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(AppConstants.radiusMedium),
                                topRight: Radius.circular(AppConstants.radiusMedium),
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.image,
                                color: AppColors.neutral400,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppConstants.spacing4),
                          child: Text(
                            'Frame ${index + 1}',
                            style: AppTextStyles.caption,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppConstants.spacing24),
          ],

          // Analysis Summary
          Text(
            'Analysis Summary',
            style: AppTextStyles.headlineMedium,
          ),
          const SizedBox(height: AppConstants.spacing12),
          CustomCard(
            child: Column(
              children: [
                _buildSummaryItem(
                  icon: Icons.timer,
                  label: 'Video Duration',
                  value: '15.3 seconds',
                ),
                const Divider(),
                _buildSummaryItem(
                  icon: Icons.photo_library,
                  label: 'Frames Analyzed',
                  value: '${_extractedFrames.length} key frames',
                ),
                const Divider(),
                _buildSummaryItem(
                  icon: Icons.checkroom,
                  label: 'Items Detected',
                  value: '4 clothing items',
                ),
                const Divider(),
                _buildSummaryItem(
                  icon: Icons.palette,
                  label: 'Color Palette',
                  value: '6 dominant colors',
                ),
              ],
            ),
          ),

          const SizedBox(height: AppConstants.spacing32),

          // Action Buttons
          Column(
            children: [
              CustomButton(
                text: 'View Detailed Analysis',
                onPressed: widget.onViewAnalysis,
                size: ButtonSize.large,
                icon: const Icon(Icons.analytics, size: AppConstants.iconSizeSmall),
              ),
              const SizedBox(height: AppConstants.spacing12),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Retake Video',
                      variant: ButtonVariant.outline,
                      onPressed: widget.onRetake,
                      icon: const Icon(Icons.videocam, size: AppConstants.iconSizeSmall),
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacing12),
                  Expanded(
                    child: CustomButton(
                      text: 'Save Results',
                      variant: ButtonVariant.secondary,
                      onPressed: widget.onSaveResults,
                      icon: const Icon(Icons.bookmark, size: AppConstants.iconSizeSmall),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing8),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: AppConstants.iconSizeMedium,
          ),
          const SizedBox(width: AppConstants.spacing12),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMedium,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.labelMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  String _getCurrentStepTitle() {
    final step = _processingSteps.firstWhere(
      (s) => s['status'] == _currentStatus,
      orElse: () => _processingSteps.first,
    );
    return step['title'];
  }

  IconData _getCurrentStepIcon() {
    final step = _processingSteps.firstWhere(
      (s) => s['status'] == _currentStatus,
      orElse: () => _processingSteps.first,
    );
    return step['icon'];
  }
}
