import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/gradient_container.dart';
import '../widgets/common/image_loader.dart'; // added

class FavoritesScreen extends StatefulWidget {
  final List<Product>? favoriteProducts;
  final Function(Product)? onProductSelect;
  final Function(Product)? onRemoveFromFavorites;
  final VoidCallback? onClearAll;
  final Function(Product)? onTryOnProduct; // added

  const FavoritesScreen({
    Key? key,
    this.favoriteProducts,
    this.onProductSelect,
    this.onRemoveFromFavorites,
    this.onClearAll,
    this.onTryOnProduct,
  }) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isGridView = true;

  // Mock categories
  final List<String> _categories = ['All', 'Tops', 'Bottoms', 'Shoes', 'Accessories'];
  int _selectedCategoryIndex = 0;

  // Mock favorite products data
  late List<Product> _mockProducts;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
    _initializeMockData();
  }

  void _initializeMockData() {
    _mockProducts = [
      Product(
        id: '1',
        title: 'Classic Denim Jacket',
        name: 'Classic Denim Jacket',
        brand: 'Urban Style',
        platform: 'Urban Style',
        price: 79.99,
        originalPrice: 99.99,
        image: sampleImage(0),
        images: [sampleImage(0), sampleImage(3)],
        platformLogo: sampleImage(4),
        rating: 4.5,
        reviews: 128,
        reviewCount: 128,
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['Blue', 'Black'],
        description: 'A timeless denim jacket perfect for any casual outfit.',
      ),
      Product(
        id: '2',
        title: 'Vintage Band Tee',
        name: 'Vintage Band Tee',
        brand: 'Retro Vibes',
        platform: 'Retro Vibes',
        price: 24.99,
        image: sampleImage(1),
        images: [sampleImage(1)],
        platformLogo: sampleImage(2),
        rating: 4.2,
        reviews: 89,
        reviewCount: 89,
        sizes: ['XS', 'S', 'M', 'L'],
        colors: ['Black', 'White'],
        description: 'Soft cotton t-shirt with vintage band print.',
      ),
      Product(
        id: '3',
        title: 'High-Rise Jeans',
        name: 'High-Rise Jeans',
        brand: 'Denim Co.',
        platform: 'Denim Co.',
        price: 89.99,
        originalPrice: 120.00,
        image: sampleImage(2),
        images: [sampleImage(2), sampleImage(5)],
        platformLogo: sampleImage(3),
        rating: 4.7,
        reviews: 256,
        reviewCount: 256,
        sizes: ['26', '28', '30', '32'],
        colors: ['Blue', 'Black', 'White'],
        description: 'Comfortable high-rise jeans with a flattering fit.',
      ),
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Product> get _filteredProducts {
    if (_selectedCategoryIndex == 0) return _mockProducts;
    return _mockProducts; // In real app, filter by category
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Favorites',
          style: AppTextStyles.headlineSmall,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isGridView ? Icons.view_list : Icons.grid_view),
            onPressed: () {
              setState(() {
                _isGridView = !_isGridView;
              });
            },
          ),
          if (_filteredProducts.isNotEmpty)
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'clear_all') {
                  _showClearAllDialog();
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'clear_all',
                  child: Text('Clear All'),
                ),
              ],
            ),
        ],
      ),
      body: _filteredProducts.isEmpty ? _buildEmptyState() : _buildContent(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.neutral100,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.favorite_border,
                size: AppConstants.iconSizeXLarge,
                color: AppColors.neutral400,
              ),
            ),
            const SizedBox(height: AppConstants.spacing24),
            Text(
              'No Favorites Yet',
              style: AppTextStyles.headlineMedium,
            ),
            const SizedBox(height: AppConstants.spacing8),
            Text(
              'Start adding items to your favorites by tapping the heart icon on products you love.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.spacing32),
            CustomButton(
              text: 'Browse Products',
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.shopping_bag_outlined, size: AppConstants.iconSizeSmall),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        // Category Tabs
        _buildCategoryTabs(),

        // Products List/Grid
        Expanded(
          child: _isGridView ? _buildGridView() : _buildListView(),
        ),
      ],
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: AppConstants.spacing8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacing16),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final isSelected = index == _selectedCategoryIndex;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategoryIndex = index;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacing20,
                vertical: AppConstants.spacing8,
              ),
              margin: const EdgeInsets.only(right: AppConstants.spacing8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(AppConstants.radiusRound),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Text(
                _categories[index],
                style: AppTextStyles.labelMedium.copyWith(
                  color: isSelected ? AppColors.textOnPrimary : AppColors.textPrimary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(AppConstants.spacing16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: AppConstants.spacing16,
        mainAxisSpacing: AppConstants.spacing16,
      ),
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
        return _buildProductGridItem(product);
      },
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.spacing16),
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
        return _buildProductListItem(product);
      },
    );
  }

  Widget _buildProductGridItem(Product product) {
    return CustomCard(
      onTap: () => widget.onProductSelect?.call(product),
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.radiusLarge),
                topRight: Radius.circular(AppConstants.radiusLarge),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ImageLoader(url: product.images.first, fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: AppConstants.spacing8,
                    right: AppConstants.spacing8,
                    child: GestureDetector(
                      onTap: () => _removeFromFavorites(product),
                      child: Container(
                        padding: const EdgeInsets.all(AppConstants.spacing6),
                        decoration: BoxDecoration(
                          color: AppColors.background.withOpacity(0.85),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.favorite,
                          color: AppColors.error,
                          size: AppConstants.iconSizeSmall,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Product Details
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacing12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.brand,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppConstants.spacing4),
                  Text(
                    product.name,
                    style: AppTextStyles.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (product.originalPrice != null) ...[
                        const SizedBox(width: AppConstants.spacing8),
                        Text(
                          '\$${product.originalPrice!.toStringAsFixed(2)}',
                          style: AppTextStyles.bodySmall.copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductListItem(Product product) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spacing16),
      child: CustomCard(
        onTap: () => widget.onProductSelect?.call(product),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              child: SizedBox(
                width: 80,
                height: 80,
                child: ImageLoader(url: product.images.first, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: AppConstants.spacing16),
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.brand,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacing4),
                  Text(
                    product.name,
                    style: AppTextStyles.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppConstants.spacing8),
                  Row(
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (product.originalPrice != null) ...[
                        const SizedBox(width: AppConstants.spacing8),
                        Text(
                          '\$${product.originalPrice!.toStringAsFixed(2)}',
                          style: AppTextStyles.bodySmall.copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            // Action Button
            IconButton(
              onPressed: () => _removeFromFavorites(product),
              icon: const Icon(
                Icons.favorite,
                color: AppColors.error,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _removeFromFavorites(Product product) {
    setState(() {
      _mockProducts.removeWhere((p) => p.id == product.id);
    });
    widget.onRemoveFromFavorites?.call(product);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} removed from favorites'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _mockProducts.add(product);
            });
          },
        ),
      ),
    );
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Favorites'),
        content: const Text('Are you sure you want to remove all items from your favorites?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _mockProducts.clear();
              });
              widget.onClearAll?.call();
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}
