import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/product.dart';
import '../models/user_profile.dart';
import '../utils/colors.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/custom_button.dart';

class SearchScreen extends StatefulWidget {
  final VoidCallback onBack;
  final Function(Product) onProductSelect;
  final UserProfile userProfile;

  const SearchScreen({
    Key? key,
    required this.onBack,
    required this.onProductSelect,
    required this.userProfile,
  }) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'all';
  RangeValues _priceRange = const RangeValues(500, 5000);
  List<String> _selectedBrands = ['zara'];
  List<String> _selectedPlatforms = ['amazon', 'flipkart', 'myntra'];
  String _sortBy = 'relevance';

  final List<Category> _categories = [
    Category(id: 'shirts', name: 'Shirts', count: 1247),
    Category(id: 'pants', name: 'Pants', count: 892),
    Category(id: 'dresses', name: 'Dresses', count: 634),
    Category(id: 'shoes', name: 'Shoes', count: 1456),
    Category(id: 'accessories', name: 'Accessories', count: 789),
  ];

  final List<Brand> _brands = [
    Brand(id: 'nike', name: 'Nike'),
    Brand(id: 'adidas', name: 'Adidas'),
    Brand(id: 'zara', name: 'Zara'),
    Brand(id: 'hm', name: 'H&M'),
    Brand(id: 'uniqlo', name: 'Uniqlo'),
  ];

  final List<Platform> _platforms = [
    Platform(id: 'amazon', name: 'Amazon', logo: '🟠'),
    Platform(id: 'flipkart', name: 'Flipkart', logo: '🔵'),
    Platform(id: 'meesho', name: 'Meesho', logo: '🟣'),
    Platform(id: 'myntra', name: 'Myntra', logo: '🟡'),
  ];

  final List<Product> _mockResults = [
    Product(
      id: '1',
      title: 'Casual Cotton Shirt',
      price: 1299,
      originalPrice: 1999,
      platform: 'Amazon',
      rating: 4.3,
      reviews: 2847,
      image: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=200&h=200&fit=crop',
      platformLogo: '🟠',
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Black', 'White', 'Navy'],
      description: 'High-quality fabric with excellent fit and comfort.',
      aiMatch: 94,
    ),
    Product(
      id: '2',
      title: 'Slim Fit Jeans',
      price: 1899,
      platform: 'Flipkart',
      rating: 4.5,
      reviews: 1203,
      image: 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=200&h=200&fit=crop',
      platformLogo: '🔵',
      sizes: ['28', '30', '32', '34'],
      colors: ['Blue', 'Black', 'Gray'],
      description: 'Premium denim with perfect fit.',
      aiMatch: 89,
    ),
    Product(
      id: '3',
      title: 'Formal Blazer',
      price: 3499,
      originalPrice: 4999,
      platform: 'Myntra',
      rating: 4.2,
      reviews: 856,
      image: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop',
      platformLogo: '🟡',
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Black', 'Navy', 'Gray'],
      description: 'Professional blazer for formal occasions.',
      aiMatch: 91,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleBrand(String brandId) {
    setState(() {
      if (_selectedBrands.contains(brandId)) {
        _selectedBrands.remove(brandId);
      } else {
        _selectedBrands.add(brandId);
      }
    });
  }

  void _togglePlatform(String platformId) {
    setState(() {
      if (_selectedPlatforms.contains(platformId)) {
        _selectedPlatforms.remove(platformId);
      } else {
        _selectedPlatforms.add(platformId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildAISuggestions(),
            Expanded(
              child: _buildSearchResults(),
            ),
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
      child: Column(
        children: [
          // Search bar with back button and filter
          Row(
            children: [
              IconButton(
                onPressed: widget.onBack,
                icon: const Icon(
                  Icons.arrow_back,
                  color: AppColors.neutral600,
                ),
              ),
              Expanded(
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.neutral50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      hintText: 'Search for clothes, brands, or styles...',
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.neutral400,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                onPressed: () => _showFilterSheet(context),
                icon: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.neutral200),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.tune,
                    color: AppColors.neutral600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Categories
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildCategoryChip('all', 'All', true),
                const SizedBox(width: 8),
                ..._categories.map((category) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _buildCategoryChip(
                    category.id,
                    '${category.name} (${category.count})',
                    false,
                  ),
                )).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String id, String label, bool isAll) {
    final isSelected = _selectedCategory == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.neutral300,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.neutral600,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildAISuggestions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.neutral100, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'AI Suggested for You',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 32,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: widget.userProfile.stylePreferences.map((style) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primary),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      style,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Results header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_mockResults.length} results found',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.neutral600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.success,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'AI Enhanced',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Results list
          Expanded(
            child: ListView.separated(
              itemCount: _mockResults.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final product = _mockResults[index];
                return _buildProductCard(product);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    final isTrending = product.id == '1' || product.id == '3'; // Mock trending

    return CustomCard(
      onTap: () => widget.onProductSelect(product),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: product.image,
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      width: 96,
                      height: 96,
                      color: AppColors.neutral200,
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 96,
                      height: 96,
                      color: AppColors.neutral200,
                      child: const Icon(Icons.image),
                    ),
                  ),
                ),
                if (isTrending)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.trending_up,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),

            // Product details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.neutral900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  product.platformLogo,
                                  style: const TextStyle(fontSize: 14),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  product.platform,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.neutral500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${product.aiMatch}% match',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Price and rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            '₹${product.price.toInt()}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.neutral900,
                            ),
                          ),
                          if (product.originalPrice != null) ...[
                            const SizedBox(width: 8),
                            Text(
                              '₹${product.originalPrice!.toInt()}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.neutral500,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: AppColors.secondary,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${product.rating}',
                            style: const TextStyle(fontSize: 14),
                          ),
                          Text(
                            ' (${product.reviews})',
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.neutral500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // AI Insights badges
                  Wrap(
                    spacing: 8,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.success),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Perfect for your body type',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.success,
                          ),
                        ),
                      ),
                      if (isTrending)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.secondary),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Trending',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.secondary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.neutral300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const Icon(Icons.tune, size: 20),
                    const SizedBox(width: 8),
                    const Text(
                      'Filters',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Done'),
                    ),
                  ],
                ),
              ),

              // Filter content
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAIPersonalizationSection(),
                      const SizedBox(height: 24),
                      _buildPriceRangeSection(),
                      const SizedBox(height: 24),
                      _buildPlatformsSection(),
                      const SizedBox(height: 24),
                      _buildBrandsSection(),
                      const SizedBox(height: 24),
                      _buildSortSection(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAIPersonalizationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0x1A2563EB), Color(0x1AF59E0B)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
                  const SizedBox(width: 8),
                  const Text(
                    'AI Personalization',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildCheckboxItem('Match my body type (${widget.userProfile.bodyType})', true),
              _buildCheckboxItem('Match my skin tone (${widget.userProfile.skinTone})', true),
              _buildCheckboxItem('My style preferences', true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRangeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Price Range',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 16),
        RangeSlider(
          values: _priceRange,
          min: 100,
          max: 10000,
          divisions: 99,
          labels: RangeLabels(
            '₹${_priceRange.start.round()}',
            '₹${_priceRange.end.round()}',
          ),
          onChanged: (values) => setState(() => _priceRange = values),
          activeColor: AppColors.primary,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('₹${_priceRange.start.round()}'),
            Text('₹${_priceRange.end.round()}'),
          ],
        ),
      ],
    );
  }

  Widget _buildPlatformsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Shopping Platforms',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        ..._platforms.map((platform) => _buildCheckboxItem(
          '${platform.logo} ${platform.name}',
          _selectedPlatforms.contains(platform.id),
          onChanged: () => _togglePlatform(platform.id),
        )).toList(),
      ],
    );
  }

  Widget _buildBrandsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Brands',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        ..._brands.map((brand) => _buildCheckboxItem(
          brand.name,
          _selectedBrands.contains(brand.id),
          onChanged: () => _toggleBrand(brand.id),
        )).toList(),
      ],
    );
  }

  Widget _buildSortSection() {
    final sortOptions = [
      SortOption(id: 'relevance', name: 'AI Relevance'),
      SortOption(id: 'price-low', name: 'Price: Low to High'),
      SortOption(id: 'price-high', name: 'Price: High to Low'),
      SortOption(id: 'rating', name: 'Customer Rating'),
      SortOption(id: 'newest', name: 'Newest First'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sort By',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        ...sortOptions.map((option) => _buildRadioItem(
          option.name,
          _sortBy == option.id,
          onChanged: () => setState(() => _sortBy = option.id),
        )).toList(),
      ],
    );
  }

  Widget _buildCheckboxItem(String label, bool value, {VoidCallback? onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: onChanged != null ? (_) => onChanged() : null,
            activeColor: AppColors.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioItem(String label, bool selected, {VoidCallback? onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Radio<bool>(
            value: true,
            groupValue: selected,
            onChanged: onChanged != null ? (_) => onChanged() : null,
            activeColor: AppColors.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// Helper classes
class Category {
  final String id;
  final String name;
  final int count;

  Category({required this.id, required this.name, required this.count});
}

class Brand {
  final String id;
  final String name;

  Brand({required this.id, required this.name});
}

class Platform {
  final String id;
  final String name;
  final String logo;

  Platform({required this.id, required this.name, required this.logo});
}

class SortOption {
  final String id;
  final String name;

  SortOption({required this.id, required this.name});
}