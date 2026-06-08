/// A customer review (used by the Reviews feature).
class Review {
  final String author;
  final String product;
  final double rating;
  final String comment;

  const Review({
    required this.author,
    required this.product,
    required this.rating,
    required this.comment,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      author: json['author'] as String,
      product: json['product'] as String,
      rating: (json['rating'] as num).toDouble(),
      comment: json['comment'] as String,
    );
  }
}
