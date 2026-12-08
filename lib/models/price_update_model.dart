class PriceUpdateModel {
  final String productId;
  final double price;
  final DateTime updatedAt;

  const PriceUpdateModel({
    required this.productId,
    required this.price,
    required this.updatedAt,
  });

  factory PriceUpdateModel.fromJson(
    Map<String, dynamic> json,
    DateTime updatedAt,
  ) {
    return PriceUpdateModel(
      productId: json['productId'] as String,
      price: (json['price'] as num).toDouble(),
      updatedAt: updatedAt,
    );
  }
}
