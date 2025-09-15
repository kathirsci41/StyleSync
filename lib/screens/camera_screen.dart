import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/gradient_container.dart';

class CameraScreen extends StatefulWidget {
  final Function(String imageData, {String? videoData})? onCapture;
  final VoidCallback? onGallery;
  final VoidCallback? onSwitchCamera;
  final VoidCallback? onFlashToggle;
  final VoidCallback? onClose;
  final VoidCallback? onBack;
  final bool? isVideoMode;
  final Function(bool)? onToggleVideoMode;

  const CameraScreen({
    Key? key,
    this.onCapture,
    this.onGallery,
    this.onSwitchCamera,
    this.onFlashToggle,
    this.onClose,
    this.onBack,
    this.isVideoMode,
    this.onToggleVideoMode,
  }) : super(key: key);

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;
  bool _isFlashOn = false;
  bool _isRecording = false;
  bool _isFrontCamera = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleFlash() {
    setState(() {
      _isFlashOn = !_isFlashOn;
    });
    widget.onFlashToggle?.call();
  }

  void _switchCamera() {
    setState(() {
      _isFrontCamera = !_isFrontCamera;
    });
    widget.onSwitchCamera?.call();
  }

  void _handleCapture() {
    if (_isRecording) {
      setState(() {
        _isRecording = false;
      });
      _animationController.repeat(reverse: true);
      // Call onCapture with video data when recording stops
      widget.onCapture?.call('mock_image_data', videoData: 'mock_video_data');
    } else {
      // Call onCapture with image data for photo capture
      widget.onCapture?.call('mock_image_data');
    }
  }

  void _startRecording() {
    setState(() {
      _isRecording = true;
    });
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera Preview (Placeholder)
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black,
            child: const Center(
              child: Text(
                'Camera Preview\n(Camera service integration required)',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          // Camera Overlay
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withOpacity(0.3),
                ],
                stops: const [0.0, 0.2, 0.8, 1.0],
              ),
            ),
          ),

          // Top Controls
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacing16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Close Button
                  _buildControlButton(
                    icon: Icons.close,
                    onTap: widget.onClose,
                  ),

                  // Camera Mode Indicator
                  GradientContainer(
                    gradientType: GradientType.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacing16,
                      vertical: AppConstants.spacing8,
                    ),
                    child: Text(
                      'Style Capture',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.textOnPrimary,
                      ),
                    ),
                  ),

                  // Flash Toggle
                  _buildControlButton(
                    icon: _isFlashOn ? Icons.flash_on : Icons.flash_off,
                    onTap: _toggleFlash,
                    isActive: _isFlashOn,
                  ),
                ],
              ),
            ),
          ),

          // Bottom Controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacing24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Camera Instructions
                    Container(
                      padding: const EdgeInsets.all(AppConstants.spacing16),
                      margin: const EdgeInsets.only(bottom: AppConstants.spacing24),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.camera_alt,
                            color: AppColors.textOnPrimary,
                            size: AppConstants.iconSizeMedium,
                          ),
                          const SizedBox(height: AppConstants.spacing8),
                          Text(
                            'Capture your outfit for AI analysis',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textOnPrimary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppConstants.spacing4),
                          Text(
                            'Make sure you\'re well-lit and in frame',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textOnPrimary.withOpacity(0.8),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    // Camera Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Gallery Button
                        _buildActionButton(
                          icon: Icons.photo_library,
                          label: 'Gallery',
                          onTap: widget.onGallery,
                        ),

                        // Capture Button
                        AnimatedBuilder(
                          animation: _pulseAnimation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: _isRecording ? _pulseAnimation.value : 1.0,
                              child: GestureDetector(
                                onTap: _handleCapture,
                                onLongPress: _startRecording,
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _isRecording
                                        ? AppColors.error
                                        : AppColors.textOnPrimary,
                                    border: Border.all(
                                      color: AppColors.textOnPrimary,
                                      width: 4,
                                    ),
                                  ),
                                  child: Icon(
                                    _isRecording ? Icons.stop : Icons.camera_alt,
                                    color: _isRecording
                                        ? AppColors.textOnPrimary
                                        : Colors.black,
                                    size: AppConstants.iconSizeLarge,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        // Switch Camera Button
                        _buildActionButton(
                          icon: Icons.flip_camera_ios,
                          label: 'Flip',
                          onTap: _switchCamera,
                        ),
                      ],
                    ),

                    const SizedBox(height: AppConstants.spacing16),

                    // Recording Indicator
                    if (_isRecording)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spacing12,
                          vertical: AppConstants.spacing6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.error,
                          borderRadius: BorderRadius.circular(AppConstants.radiusRound),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.textOnPrimary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: AppConstants.spacing8),
                            Text(
                              'Recording...',
                              style: AppTextStyles.labelSmall.copyWith(
                                color: AppColors.textOnPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Camera Grid Overlay (Optional)
          if (!_isRecording)
            CustomPaint(
              size: Size.infinite,
              painter: GridPainter(),
            ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    VoidCallback? onTap,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary
              : Colors.black.withOpacity(0.6),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: AppColors.textOnPrimary,
          size: AppConstants.iconSizeMedium,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: AppColors.textOnPrimary,
              size: AppConstants.iconSizeMedium,
            ),
          ),
          const SizedBox(height: AppConstants.spacing8),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textOnPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

// Grid Painter for Camera Guidelines
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..strokeWidth = 1;

    // Vertical lines
    final verticalSpacing = size.width / 3;
    for (int i = 1; i < 3; i++) {
      canvas.drawLine(
        Offset(verticalSpacing * i, 0),
        Offset(verticalSpacing * i, size.height),
        paint,
      );
    }

    // Horizontal lines
    final horizontalSpacing = size.height / 3;
    for (int i = 1; i < 3; i++) {
      canvas.drawLine(
        Offset(0, horizontalSpacing * i),
        Offset(size.width, horizontalSpacing * i),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
