/// Data model representing a registered product.
/// Maintains strongly typed fields and provides mapping utilities
/// for displaying results in dialogs.
class ProductData {
  final String name; // Product name entered by user.
  final String serial; // Serial number identifier.
  final double price; // Numeric price (positive value expected).
  final String category; // One of: Electronics, Furniture, Clothing.

  ProductData({
    required this.name,
    required this.serial,
    required this.price,
    required this.category,
  });

  /// Converts product data into a string-keyed map for UI display.
  Map<String, String> toMap() {
    return {
      'Product Name': name,
      'Serial Number': serial,
      'Price': price.toStringAsFixed(2),
      'Category': category,
    };
  }

  /// Factory helper to build a ProductData from raw controller strings.
  /// Safely parses price; assumes validation already ensured correctness.
  factory ProductData.fromControllers({
    required String name,
    required String serial,
    required String price,
    required String category,
  }) {
    return ProductData(
      name: name.trim(),
      serial: serial.trim(),
      price: double.parse(price),
      category: category,
    );
  }
}
