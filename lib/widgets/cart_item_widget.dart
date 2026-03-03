import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/shop_provider.dart';

class CartItemWidget extends StatelessWidget {
  final Product product;

  const CartItemWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final shop = context.read<ShopProvider>();

    return ListTile(
      leading: Image.asset(product.image, width: 50),
      title: Text(product.name),
      subtitle: Text("${product.price} sum"),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () => shop.decrement(product),
          ),
          Text(product.quantity.toString()),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => shop.increment(product),
          ),
          IconButton(
            icon: const Icon(Icons.cancel),
            onPressed: () => shop.removeFromCart(product),
          ),
        ],
      ),
    );
  }
}