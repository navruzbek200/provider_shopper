class Product {
  final int id;
  final String name;
  final String image;
  final double price;

  bool isLiked;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.isLiked = false,
    this.quantity = 1,
  });
}