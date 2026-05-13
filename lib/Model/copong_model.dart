 class Coupon {
  final String code;
  final double discountValue;
  final String discountType;

  Coupon({
    required this.code, 
    required this.discountValue, 
    required this.discountType
  });

  factory Coupon.fromJson(Map<String, dynamic> json) {
    return Coupon(
      // Use ?? '' to ensure it never gets a Null value for a String field
      code: json['code'] ?? '', 
      discountType: json['discount_type'] ?? 'PERCENT',
      // Safely parse the value
      discountValue: double.tryParse(json['discount_value']?.toString() ?? '0') ?? 0.0,
    );
  }
}