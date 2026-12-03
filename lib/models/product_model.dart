// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final String id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final String creationAt;
  final String imagePath;

  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.creationAt,
    required this.imagePath,
  });

  factory ProductModel.fromFirestore(
    Map<String, dynamic> json,
    String documentId,
  ) {
    return ProductModel(
      id: json['id'] ?? documentId,
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      imagePath: json['imagePath'] ?? '',
      creationAt: json['creationAt'] ?? '',
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      imagePath: json['imagePath'] ?? '',
      creationAt: json['creationAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'imagePath': imagePath,
      'creationAt': creationAt,
    };
  }

  @override
  List<Object> get props => [
    id,
    title,
    price,
    description,
    category,
    image,
    imagePath,
    creationAt,
  ];
}
