import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/shop_provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            color: Colors.grey.shade300,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// LIKE BUTTON
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: Icon(
                product.isLiked
                    ? Icons.favorite
                    : Icons.favorite_border,
                color:
                product.isLiked ? Colors.red : Colors.grey,
              ),
              onPressed: () {
                shop.toggleLike(product);
              },
            ),
          ),

          /// IMAGE
          Expanded(
            child: Center(
              child: Image.asset(
                product.image,
                fit: BoxFit.contain,
              ),
            ),
          ),

          const SizedBox(height: 8),

          /// NAME
          Text(
            product.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          /// PRICE
          Text("${product.price} sum"),

          const SizedBox(height: 8),

          /// BUTTON
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                shop.addToCart(product);
              },
              child: const Text("Add to cart"),
            ),
          ),
        ],
      ),
    );
  }
}