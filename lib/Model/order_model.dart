class OrderModel {
  final int id;
  final String status;
  final String totalAmount;
  final String createdAt;
  final List<OrderItem> items;

  OrderModel({
    required this.id,
    required this.status,
    required this.totalAmount,
    required this.createdAt,
    required this.items,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      status: json['status'],
      totalAmount: json['total_amount'],
      createdAt: json['createdAt'],
      items: (json['order_items'] as List)
          .map((e) => OrderItem.fromJson(e))
          .toList(),
    );
  }
}

class OrderItem {
  final int quantity;
  final String price;
  final String title;
  final String thumbnail;

  OrderItem({
    required this.quantity,
    required this.price,
    required this.title,
    required this.thumbnail,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      quantity: json['quantity'],
      price: json['price'],
      title: json['product']?['title'],
      thumbnail: json['product']['thumbnail_url'],
    );
  }
}
