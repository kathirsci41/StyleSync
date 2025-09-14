import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/user_profile.dart';
import '../utils/colors.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  final UserProfile userProfile;
  final Function(UserProfile) onUpdateProfile;

  const ProfileScreen({
    Key? key,
    required this.userProfile,
    required this.onUpdateProfile,
  }) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  bool _isEditing = false;
  late UserProfile _editedProfile;
  late TabController _tabController;

  final List<StyleCategory> _styleCategories = [
    StyleCategory(id: 'casual', name: 'Casual'),
    StyleCategory(id: 'business', name: 'Business Casual'),
    StyleCategory(id: 'formal', name: 'Formal'),
    StyleCategory(id: 'streetwear', name: 'Streetwear'),
    StyleCategory(id: 'bohemian', name: 'Bohemian'),
    StyleCategory(id: 'minimalist', name: 'Minimalist'),
    StyleCategory(id: 'vintage', name: 'Vintage'),
    StyleCategory(id: 'sporty', name: 'Sporty'),
  ];

  final List<ColorPreference> _colorPreferences = [
    ColorPreference(
      name: 'Neutrals',
      colors: [Colors.black, Colors.white, Color(0xFF8B7355), Colors.grey],
      selected: true,
    ),
    ColorPreference(
      name: 'Earth Tones',
      colors: [Color(0xFF8B4513), Color(0xFF228B22), Color(0xFFA0522D), Color(0xFFCD853F)],
      selected: false,
    ),
    ColorPreference(
      name: 'Cool Tones',
      colors: [Color(0xFF4169E1), Color(0xFF008B8B), Color(0xFF6A5ACD), Color(0xFF708090)],
      selected: true,
    ),
    ColorPreference(
      name: 'Warm Tones',
      colors: [Color(0xFFFF6347), Color(0xFFFF8C00), Color(0xFFFFD700), Color(0xFFDC143C)],
      selected: false,
    ),
    ColorPreference(
      name: 'Pastels',
      colors: [Color(0xFFFFB6C1), Color(0xFFE6E6FA), Color(0xFFF0E68C), Color(0xFF98FB98)],
      selected: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _editedProfile = widget.userProfile;
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _handleSave() {
    widget.onUpdateProfile(_editedProfile);
    setState(() {
      _isEditing = false;
    });
  }

  void _handleMeasurementChange(String field, String value) {
    setState(() {
      _editedProfile = _editedProfile.copyWith(
        measurements: Map.from(_editedProfile.measurements)..[field] = value,
      );
    });
  }

  void _handleStyleToggle(String styleName) {
    setState(() {
      List<String> currentPreferences = List.from(_editedProfile.stylePreferences);
      if (currentPreferences.contains(styleName)) {
        currentPreferences.remove(styleName);
      } else {
        currentPreferences.add(styleName);
      }
      _editedProfile = _editedProfile.copyWith(stylePreferences: currentPreferences);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            // Profile Header Card
            _buildProfileHeader(),
            // Tabs
            Expanded(child: _buildTabs()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.neutral100, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.neutral900,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.settings,
              color: AppColors.neutral600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: CustomCard(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Avatar with camera button
              Stack(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundImage: CachedNetworkImageProvider(widget.userProfile.avatar),
                  ),
                  Positioned(
                    bottom: -2,
                    right: -2,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Name and email
              Text(
                widget.userProfile.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutral900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.userProfile.email,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.neutral600,
                ),
              ),
              const SizedBox(height: 20),

              // AI Profile Summary
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0x1A2563EB),
                      Color(0x1AF59E0B),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'AI Style Profile',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatItem('94%', 'Style Accuracy', AppColors.primary),
                        _buildStatItem('127', 'Items Tried', AppColors.success),
                        _buildStatItem('15', 'Purchases', AppColors.secondary),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.neutral600,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildTabs() {
    return Column(
      children: [
        // Tab Bar
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.neutral100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            labelColor: AppColors.neutral900,
            unselectedLabelColor: AppColors.neutral600,
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            tabs: const [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.straighten, size: 16),
                    SizedBox(width: 8),
                    Text('Body'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.palette, size: 16),
                    SizedBox(width: 8),
                    Text('Style'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.settings, size: 16),
                    SizedBox(width: 8),
                    Text('Settings'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Tab Views
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildMeasurementsTab(),
              _buildStyleTab(),
              _buildSettingsTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMeasurementsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Header with edit button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Body Measurements',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.neutral900,
                ),
              ),
              TextButton.icon(
                onPressed: () => setState(() => _isEditing = !_isEditing),
                icon: Icon(
                  _isEditing ? Icons.close : Icons.edit,
                  size: 16,
                ),
                label: Text(_isEditing ? 'Cancel' : 'Edit'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Measurements grid
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildMeasurementGrid(),
                  if (_isEditing) ...[
                    const SizedBox(height: 24),
                    CustomButton(
                      text: 'Save Changes',
                      onPressed: _handleSave,
                      width: double.infinity,
                      gradient: AppColors.primaryGradient,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // AI Analysis
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'AI Analysis',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildAnalysisItem('Body Type', widget.userProfile.bodyType),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Skin Tone',
                        style: TextStyle(color: AppColors.neutral700),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFDBAE), Color(0xFFD4A574)],
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.neutral300),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.neutral300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.userProfile.skinTone,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.neutral700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildMeasurementGrid() {
    final measurements = [
      ('Height', 'height'),
      ('Weight', 'weight'),
      ('Chest', 'chest'),
      ('Waist', 'waist'),
      ('Hips', 'hips'),
      ('Shoe Size', 'shoeSize'),
    ];

    return Column(
      children: [
        for (int i = 0; i < measurements.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Expanded(
                  child: _buildMeasurementField(
                    measurements[i].$1,
                    measurements[i].$2,
                  ),
                ),
                if (i + 1 < measurements.length) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMeasurementField(
                      measurements[i + 1].$1,
                      measurements[i + 1].$2,
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildMeasurementField(String label, String field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.neutral900,
          ),
        ),
        const SizedBox(height: 8),
        if (_isEditing)
          TextFormField(
            initialValue: _editedProfile.measurements[field],
            onChanged: (value) => _handleMeasurementChange(field, value),
            decoration: InputDecoration(
              hintText: widget.userProfile.measurements[field],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
          )
        else
          Text(
            widget.userProfile.measurements[field] ?? '',
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.neutral700,
            ),
          ),
      ],
    );
  }

  Widget _buildAnalysisItem(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.neutral700),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.neutral300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.neutral700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStyleTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Style Preferences',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.neutral900,
            ),
          ),
          const SizedBox(height: 20),

          // Style Categories
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Preferred Styles',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _styleCategories.map((style) {
                      final isSelected = _editedProfile.stylePreferences.contains(style.name);
                      return GestureDetector(
                        onTap: () => _handleStyleToggle(style.name),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : Colors.transparent,
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.neutral300,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            style.name,
                            style: TextStyle(
                              color: isSelected ? Colors.white : AppColors.neutral700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Color Preferences
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Color Preferences',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ..._colorPreferences.map((colorGroup) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.neutral200),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Row(
                                children: colorGroup.colors.map((color) => Container(
                                  width: 16,
                                  height: 16,
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                )).toList(),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                colorGroup.name,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Switch(
                            value: colorGroup.selected,
                            onChanged: (value) {
                              setState(() {
                                colorGroup.selected = value;
                              });
                            },
                            activeColor: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  )).toList(),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Fit Preferences
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Fit Preferences',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSliderPreference('Shirt Fit', 'Slim', 0.7),
                  const SizedBox(height: 16),
                  _buildSliderPreference('Pant Fit', 'Regular', 0.5),
                ],
              ),
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildSliderPreference(String label, String value, double sliderValue) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.neutral600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.primary,
            thumbColor: AppColors.primary,
          ),
          child: Slider(
            value: sliderValue,
            onChanged: (value) {
              // Handle slider change
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label.contains('Shirt') ? 'Loose' : 'Relaxed',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.neutral500,
              ),
            ),
            Text(
              label.contains('Shirt') ? 'Fitted' : 'Skinny',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.neutral500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSettingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Settings',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.neutral900,
            ),
          ),
          const SizedBox(height: 20),

          // Notifications
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildNotificationItem(
                    Icons.notifications,
                    'New Recommendations',
                    'Get notified about new AI suggestions',
                    true,
                  ),
                  const Divider(),
                  _buildNotificationItem(
                    Icons.favorite,
                    'Price Drops',
                    'Alert me when saved items go on sale',
                    true,
                  ),
                  const Divider(),
                  _buildNotificationItem(
                    Icons.auto_awesome,
                    'Style Tips',
                    'Weekly styling advice from AI',
                    false,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Privacy & Security
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Privacy & Security',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSettingsItem(Icons.shield, 'Privacy Settings'),
                  _buildSettingsItem(Icons.person, 'Data & Analytics'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Support
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Support',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSettingsItem(Icons.help_outline, 'Help Center'),
                  _buildSettingsItem(
                    Icons.logout,
                    'Sign Out',
                    textColor: Colors.red,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(
      IconData icon,
      String title,
      String subtitle,
      bool value,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.neutral600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.neutral600,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: (newValue) {
              // Handle switch change
            },
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title, {Color? textColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: textColor ?? AppColors.neutral600,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      color: textColor ?? AppColors.neutral900,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: textColor ?? AppColors.neutral400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Helper classes
class StyleCategory {
  final String id;
  final String name;

  StyleCategory({required this.id, required this.name});
}

class ColorPreference {
  final String name;
  final List<Color> colors;
  bool selected;

  ColorPreference({
    required this.name,
    required this.colors,
    required this.selected,
  });
}