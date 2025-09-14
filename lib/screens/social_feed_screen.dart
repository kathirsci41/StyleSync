import 'package:flutter/material.dart';

class SocialFeedScreen extends StatelessWidget {
  final VoidCallback onBack;

  const SocialFeedScreen({
    Key? key,
    required this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ask People'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onBack,
        ),
      ),
      body: const Center(
        child: Text('Social feed functionality coming soon'),
      ),
    );
  }
}