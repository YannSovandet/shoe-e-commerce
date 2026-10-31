class CartItem {
  final int id; // cart_items.id
  final int productId;
  final int productSizeId; // needed for the match above — make sure your API includes this
  final String name;
  final String? image;
  final String size;
  final String? color;
  final double price;
  final int quantity;
  final double discountPercent;
  final double? discountPrice; // null if no discount
  final double deliveryFee;
  final double subtotal;

  CartItem({
    required this.id,
    required this.productId,
    required this.productSizeId,
    required this.name,
    this.image,
    required this.size,
    this.color,
    required this.price,
    required this.quantity,
    required this.discountPercent,
    this.discountPrice,
    required this.deliveryFee,
    required this.subtotal,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      productId: json['product_id'],
      productSizeId: json['product_size_id'], // add this to your Laravel formatItem() response
      name: json['name'],
      image: json['image'],
      size: json['size'],
      color: json['color'],
      price: double.parse(json['price'].toString()),
      quantity: json['quantity'],
      discountPercent: double.parse(json['discount_percent'].toString()),
      discountPrice: json['discount_price'] != null
          ? double.parse(json['discount_price'].toString())
          : null,
      deliveryFee: double.parse(json['delivery_fee'].toString()),
      subtotal: double.parse(json['subtotal'].toString()),
    );
  }
}