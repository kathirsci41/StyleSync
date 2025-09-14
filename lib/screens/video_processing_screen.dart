import 'package:flutter/material.dart';
import '../utils/colors.dart';

class VideoProcessingScreen extends StatelessWidget {
  final String? videoData;
  final VoidCallback onComplete;
  final VoidCallback onBack;

  const VideoProcessingScreen({
    Key? key,
    this.videoData,
    required this.onComplete,
    required this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Auto complete after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      onComplete();
    });

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 3,
            ),
            const SizedBox(height: 24),
            const Text(
              'Processing Video...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'AI is analyzing your style',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}