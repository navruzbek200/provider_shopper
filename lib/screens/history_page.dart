import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shop_provider.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final liked = context.watch<ShopProvider>().likedProducts;

    return Scaffold(
      appBar: AppBar(title: const Text("Liked Products")),
      body: liked.isEmpty
          ? const Center(child: Text("No liked products"))
          : ListView.builder(
        itemCount: liked.length,
        itemBuilder: (context, index) {
          final product = liked[index];
          return ListTile(
            leading: Image.asset(product.image, width: 50),
            title: Text(product.name),
            subtitle: Text("${product.price} sum"),
          );
        },
      ),
    );
  }
}