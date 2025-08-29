import 'package:flutter/material.dart';

class ProductItem {
  final String name;
  final String price;
  final String image;
  final double rating;
  bool isFavorite;

  ProductItem({
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.isFavorite,
  });
}

class CategoryItem {
  final IconData icon;
  final String name;
  final Color color;

  CategoryItem({required this.icon, required this.name, required this.color});
}
