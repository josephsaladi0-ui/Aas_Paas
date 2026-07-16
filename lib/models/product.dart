import 'package:flutter/material.dart';

class Product {
  final String? id;
  final String name;
  final String price;
  final String unit;
  final String image;

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.image,
  });

  factory Product.fromFirestore(Map<String, dynamic> data, String docId) {
    return Product(
      id: docId,
      name: data['name'] ?? '',
      price: data['price'] ?? '',
      unit: data['unit'] ?? '',
      image: data['image'] ?? '',
    );
  }

  Widget buildImage({
    BoxFit fit = BoxFit.cover,
    double? width,
    double? height,
  }) {
    if (image.startsWith('http')) {
      return Image.network(
        image,
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.broken_image, color: Colors.grey);
        },
      );
    } else {
      return Image.asset(image, fit: fit, width: width, height: height);
    }
  }
}
