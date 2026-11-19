class CartItemModel {
  final String productId;
  final String size;
  int quantity;

  CartItemModel({
    required this.productId,
    required this.size,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {'productId': productId, 'size': size, 'quantity': quantity};
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: json['productId'],
      size: json['size'] ?? 'S',
      quantity: json['quantity'],
    );
  }
}
