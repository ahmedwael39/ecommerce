class WishlistProduct {
  final String id;
  final String title;
  final String imageCover;
  final double price;

  WishlistProduct({
    required this.id,
    required this.title,
    required this.imageCover,
    required this.price,
  });

  factory WishlistProduct.fromJson(Map<String, dynamic> json) {
    return WishlistProduct(
      id: json['_id'],
      title: json['title'],
      imageCover: json['imageCover'],
      price: (json['price'] as num).toDouble(),
    );
  }
}
