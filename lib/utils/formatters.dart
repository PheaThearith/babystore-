/// Small formatting helpers shared across screens.
class Formatters {
  Formatters._();

  /// `12.99` -> `$12.99`
  static String price(double value) => '\$${value.toStringAsFixed(2)}';
}
