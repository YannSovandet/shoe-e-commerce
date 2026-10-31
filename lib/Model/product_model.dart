import '../helper/helper.dart';

class ProductSize {
  final int id;
  final String label;
  final int stock;

  ProductSize({
    required this.id,
    required this.label,
    required this.stock,
  });

  factory ProductSize.fromJson(Map<String, dynamic> json) {
    return ProductSize(
      id: json['id'] ?? 0,
      label: json['size']?.toString() ?? '',
      stock: json['stock'] ?? 0,
    );
  }
}

class Product {
  final int id;
  final int categoryId;
  final String categoryname;
  final String title;
  final String description;
  double price;
  double discountPercentage;
  String thumbnail;
  final List<ProductSize> sizes;
  final List<String> images;
  final List<String> colors;
  String? selectedColor;
  int quantity;

  // Cart-specific fields — only populated when this Product represents
  // a line item inside the cart, not a catalog listing.
  int? productSizeId;

  Product({
    required this.id,
    required this.categoryId,
    required this.categoryname,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.thumbnail,
    required this.images,
    this.quantity = 1,
    required this.sizes,
    required this.colors,
    this.selectedColor,
    this.productSizeId,
  });

  // Alias so cart-related widgets can read `product.productId`
  // interchangeably with `product.id`.
  int get productId => id;

  // Computed discounted price, or null if there's no discount.
  double? get discountPrice {
    if (discountPercentage <= 0) return null;
    return price - (price * discountPercentage / 100);
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: _parseId(json['id']),
      categoryId: _parseId(json['category_id']),
      categoryname: json['category'] != null
          ? (json['category']['name']?.toString() ?? 'Unknown')
          : 'Unknown',
      title: json['name']?.toString() ?? 'No Title',
      description: json['description']?.toString() ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      discountPercentage:
          double.tryParse(json['discount_percentage']?.toString() ?? '0') ??
              0.0,
      thumbnail: _buildImageUrl(json['image']?.toString()),
      images: json['images'] != null
          ? (json['images'] as List)
              .map((i) => _buildImageUrl(i['image']?.toString()))
              .toList()
          : [],
      sizes: (json['sizes'] as List?)
              ?.map((e) => ProductSize.fromJson(e))
              .toList() ??
          [],
      colors: (json['colors'] as List?)
              ?.map((e) => e['color'].toString())
              .toList() ??
          [],
    );
  }

  static int _parseId(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static String _buildImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;
    return '${Helper.baseUrl}/storage/$path';
  }
}