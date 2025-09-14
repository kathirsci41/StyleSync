import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/common/custom_card.dart';

class FavoritesScreen extends StatelessWidget {
  final Function(Product) onProductSelect;
  final Function(Product) onTryOnProduct;

  const FavoritesScreen({
    Key? key,
    required this.onProductSelect,
    required this.onTryOnProduct,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Text('Your favorite items will appear here'),
      ),
    );
  }
}

class OrdersScreen extends StatelessWidget {
  final Function(Product) onProductSelect;

  const OrdersScreen({
    Key? key,
    required this.onProductSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Text('Your orders will appear here'),
      ),
    );
  }
}
