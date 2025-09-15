import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/common/custom_card.dart';
import '../widgets/common/gradient_container.dart';

enum OrderStatus { pending, confirmed, shipped, delivered, cancelled }

class Order {
  final String id;
  final String date;
  final double total;
  final OrderStatus status;
  final List<OrderItem> items;
  final String? trackingNumber;

  Order({
    required this.id,
    required this.date,
    required this.total,
    required this.status,
    required this.items,
    this.trackingNumber,
  });
}

class OrderItem {
  final String name;
  final String brand;
  final String imageUrl;
  final double price;
  final int quantity;
  final String? size;
  final String? color;

  OrderItem({
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    this.size,
    this.color,
  });
}

class OrdersScreen extends StatefulWidget {
  final Function(Order)? onOrderSelect;
  final Function(Order)? onTrackOrder;
  final Function(Order)? onReorderItems;

  const OrdersScreen({
    Key? key,
    this.onOrderSelect,
    this.onTrackOrder,
    this.onReorderItems,
  }) : super(key: key);

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> _statusTabs = ['All', 'Active', 'Delivered', 'Cancelled'];

  // Mock orders data
  late List<Order> _mockOrders;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _statusTabs.length, vsync: this);
    _initializeMockData();
  }

  void _initializeMockData() {
    _mockOrders = [
      Order(
        id: 'ORD-001',
        date: '2024-01-15',
        total: 159.98,
        status: OrderStatus.delivered,
        trackingNumber: 'TRK123456789',
        items: [
          OrderItem(
            name: 'Classic Denim Jacket',
            brand: 'Urban Style',
            imageUrl: 'https://example.com/jacket.jpg',
            price: 79.99,
            quantity: 1,
            size: 'M',
            color: 'Blue',
          ),
          OrderItem(
            name: 'High-Rise Jeans',
            brand: 'Denim Co.',
            imageUrl: 'https://example.com/jeans.jpg',
            price: 79.99,
            quantity: 1,
            size: '30',
            color: 'Blue',
          ),
        ],
      ),
      Order(
        id: 'ORD-002',
        date: '2024-01-20',
        total: 24.99,
        status: OrderStatus.shipped,
        trackingNumber: 'TRK987654321',
        items: [
          OrderItem(
            name: 'Vintage Band Tee',
            brand: 'Retro Vibes',
            imageUrl: 'https://example.com/tee.jpg',
            price: 24.99,
            quantity: 1,
            size: 'L',
            color: 'Black',
          ),
        ],
      ),
      Order(
        id: 'ORD-003',
        date: '2024-01-25',
        total: 89.99,
        status: OrderStatus.confirmed,
        items: [
          OrderItem(
            name: 'Leather Boots',
            brand: 'Boot Co.',
            imageUrl: 'https://example.com/boots.jpg',
            price: 89.99,
            quantity: 1,
            size: '9',
            color: 'Brown',
          ),
        ],
      ),
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Order> get _filteredOrders {
    switch (_tabController.index) {
      case 0: // All
        return _mockOrders;
      case 1: // Active
        return _mockOrders.where((order) =>
          order.status == OrderStatus.pending ||
          order.status == OrderStatus.confirmed ||
          order.status == OrderStatus.shipped
        ).toList();
      case 2: // Delivered
        return _mockOrders.where((order) => order.status == OrderStatus.delivered).toList();
      case 3: // Cancelled
        return _mockOrders.where((order) => order.status == OrderStatus.cancelled).toList();
      default:
        return _mockOrders;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'My Orders',
          style: AppTextStyles.headlineSmall,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          labelStyle: AppTextStyles.labelMedium,
          tabs: _statusTabs.map((status) => Tab(text: status)).toList(),
        ),
      ),
      body: _filteredOrders.isEmpty ? _buildEmptyState() : _buildOrdersList(),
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
                Icons.shopping_bag_outlined,
                size: AppConstants.iconSizeXLarge,
                color: AppColors.neutral400,
              ),
            ),
            const SizedBox(height: AppConstants.spacing24),
            Text(
              'No Orders Found',
              style: AppTextStyles.headlineMedium,
            ),
            const SizedBox(height: AppConstants.spacing8),
            Text(
              'You haven\'t placed any orders yet. Start shopping to see your orders here.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.spacing32),
            CustomButton(
              text: 'Start Shopping',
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

  Widget _buildOrdersList() {
    return TabBarView(
      controller: _tabController,
      children: _statusTabs.map((status) {
        final orders = _filteredOrders;
        return ListView.builder(
          padding: const EdgeInsets.all(AppConstants.spacing16),
          itemCount: orders.length,
          itemBuilder: (context, index) {
            return _buildOrderCard(orders[index]);
          },
        );
      }).toList(),
    );
  }

  Widget _buildOrderCard(Order order) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spacing16),
      child: CustomCard(
        onTap: () => widget.onOrderSelect?.call(order),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order ${order.id}',
                      style: AppTextStyles.titleMedium,
                    ),
                    const SizedBox(height: AppConstants.spacing4),
                    Text(
                      'Placed on ${order.date}',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                _buildStatusBadge(order.status),
              ],
            ),

            const SizedBox(height: AppConstants.spacing16),

            // Order Items Preview
            Column(
              children: order.items.take(2).map((item) => _buildOrderItemPreview(item)).toList(),
            ),

            if (order.items.length > 2) ...[
              const SizedBox(height: AppConstants.spacing8),
              Text(
                '+${order.items.length - 2} more items',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],

            const SizedBox(height: AppConstants.spacing16),

            // Order Total and Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      '\$${order.total.toStringAsFixed(2)}',
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    if (order.status == OrderStatus.shipped || order.status == OrderStatus.delivered)
                      CustomButton(
                        text: 'Track',
                        size: ButtonSize.small,
                        variant: ButtonVariant.outline,
                        onPressed: () => widget.onTrackOrder?.call(order),
                      ),
                    const SizedBox(width: AppConstants.spacing8),
                    CustomButton(
                      text: order.status == OrderStatus.delivered ? 'Reorder' : 'View',
                      size: ButtonSize.small,
                      onPressed: () => order.status == OrderStatus.delivered
                          ? widget.onReorderItems?.call(order)
                          : widget.onOrderSelect?.call(order),
                    ),
                  ],
                ),
              ],
            ),

            // Tracking Information
            if (order.trackingNumber != null && order.status == OrderStatus.shipped)
              Container(
                margin: const EdgeInsets.only(top: AppConstants.spacing16),
                padding: const EdgeInsets.all(AppConstants.spacing12),
                decoration: BoxDecoration(
                  color: AppColors.info.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.local_shipping,
                      color: AppColors.info,
                      size: AppConstants.iconSizeSmall,
                    ),
                    const SizedBox(width: AppConstants.spacing8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tracking Number',
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.info,
                            ),
                          ),
                          Text(
                            order.trackingNumber!,
                            style: AppTextStyles.bodySmall.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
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

  Widget _buildOrderItemPreview(OrderItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spacing8),
      child: Row(
        children: [
          // Item Image
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.neutral100,
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
            child: const Icon(
              Icons.image,
              color: AppColors.neutral400,
              size: AppConstants.iconSizeMedium,
            ),
          ),
          const SizedBox(width: AppConstants.spacing12),
          // Item Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: AppTextStyles.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppConstants.spacing2),
                Row(
                  children: [
                    Text(
                      item.brand,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (item.size != null) ...[
                      Text(
                        ' • Size ${item.size}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                    if (item.color != null) ...[
                      Text(
                        ' • ${item.color}',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          // Quantity and Price
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Qty: ${item.quantity}',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '\$${item.price.toStringAsFixed(2)}',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(OrderStatus status) {
    Color backgroundColor;
    Color textColor;
    String text;
    IconData icon;

    switch (status) {
      case OrderStatus.pending:
        backgroundColor = AppColors.warning.withOpacity(0.1);
        textColor = AppColors.warning;
        text = 'Pending';
        icon = Icons.schedule;
        break;
      case OrderStatus.confirmed:
        backgroundColor = AppColors.info.withOpacity(0.1);
        textColor = AppColors.info;
        text = 'Confirmed';
        icon = Icons.check_circle_outline;
        break;
      case OrderStatus.shipped:
        backgroundColor = AppColors.primary.withOpacity(0.1);
        textColor = AppColors.primary;
        text = 'Shipped';
        icon = Icons.local_shipping;
        break;
      case OrderStatus.delivered:
        backgroundColor = AppColors.success.withOpacity(0.1);
        textColor = AppColors.success;
        text = 'Delivered';
        icon = Icons.check_circle;
        break;
      case OrderStatus.cancelled:
        backgroundColor = AppColors.error.withOpacity(0.1);
        textColor = AppColors.error;
        text = 'Cancelled';
        icon = Icons.cancel;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacing12,
        vertical: AppConstants.spacing6,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusRound),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: AppConstants.iconSizeSmall,
            color: textColor,
          ),
          const SizedBox(width: AppConstants.spacing4),
          Text(
            text,
            style: AppTextStyles.labelSmall.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
