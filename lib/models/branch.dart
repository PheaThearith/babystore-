/// A physical store branch (used by Map / Nearby features).
class Branch {
  final String name;
  final String address;
  final double distanceKm;
  final bool inStock;

  const Branch({
    required this.name,
    required this.address,
    required this.distanceKm,
    required this.inStock,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      name: json['name'] as String,
      address: json['address'] as String,
      distanceKm: (json['distanceKm'] as num).toDouble(),
      inStock: json['inStock'] as bool,
    );
  }
}
