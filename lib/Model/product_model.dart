class Product {
  final int id;
  final int brandId;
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
    required this.brandId,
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
    id: json['id'],
    brandId: json['brand'] != null ? (json['brand']['id'] ?? 0) : 0,
    categoryname: json['category'] != null ? (json['category']['name'] ?? 'Unknow') : 'Unknow',
    title: json['title'] ?? 'No Title',
    description: json['description'] ?? '',
    // Use 0.0 if price is missing in the favorites response
    price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
    discountPercentage: double.tryParse(json['discount_percentage']?.toString() ?? '0') ?? 0.0,
    // Check both keys for the thumbnail
    thumbnail: (json['thumbnail_url'] ?? json['thumbnail'] ?? '').toString(),
    images: json['images'] != null 
        ? (json['images'] as List).map((i) => i['image_url'].toString()).toList() 
        : [],
   sizes: (json['sizes'] as List?)
    ?.map((e) => e['size'].toString())
    .toList() ?? [],

colors: (json['colors'] as List?)
    ?.map((e) => e['color'].toString())
    .toList() ?? [],
  );
}
}