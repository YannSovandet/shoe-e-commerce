import '../helper/helper.dart';

class Product {
  final int id;
  final int categoryId;
  final String categoryname;
  final String title;
  final String description;
  double price;
  double discountPercentage;
  String thumbnail;
  final List<String> sizes;
  final List<String> images;
  final List<String> colors;
  String? selectedSize;
  String? selectedColor;
  int quantity;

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
    this.selectedSize,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: _parseId(json['id']),
      categoryId: _parseId(json['category_id']),
      categoryname: json['category'] != null
          ? (json['shoe_type']?.toString() ?? 'Unknown')
          : 'Unknown',
      title: json['name']?.toString() ?? 'No Title',
      description: json['description']?.toString() ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      discountPercentage:
          double.tryParse(json['discount_percentage']?.toString() ?? '0') ??
              0.0,
      // Prepend storage base URL since the API returns relative paths
      thumbnail: _buildImageUrl(json['image']?.toString()),
      images: json['images'] != null
          ? (json['images'] as List)
              .map((i) => _buildImageUrl(i['image']?.toString()))
              .toList()
          : [],
      sizes: (json['sizes'] as List?)
              ?.map((e) => e['size'].toString())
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
    if (path.startsWith('http')) return path; // already a full URL
    // Adjust base to match your actual Laravel storage URL
    return '${Helper.baseUrl}/storage/$path';
  }
}