/// Plain Dart data class for a store product.
class Product {
  final String name;
  final String category;
  final String image;
  final double price;
  final double oldPrice;
  final String age;
  final double rating;

  const Product({
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.oldPrice,
    required this.age,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] as String,
      category: json['category'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
      oldPrice: (json['oldPrice'] as num).toDouble(),
      age: json['age'] as String,
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'category': category,
        'image': image,
        'price': price,
        'oldPrice': oldPrice,
        'age': age,
        'rating': rating,
      };
}
