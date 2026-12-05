class Product {
  final int id;
  final String title;
  final double price;
  final String category;
  final String imageUrl;
  final double rating;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.rating = 4.8,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}