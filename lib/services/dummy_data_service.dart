import 'package:flutter/material.dart';
import '../models/product.dart';

class DummyDataService {
  static List<CategoryItem> getCategories() {
    return [
      CategoryItem(icon: Icons.apple, name: 'Fruits', color: Colors.orange),
      CategoryItem(icon: Icons.eco, name: 'Vegetables', color: Colors.green),
      CategoryItem(
        icon: Icons.local_drink,
        name: 'Beverages',
        color: Colors.blue,
      ),
      CategoryItem(icon: Icons.cake, name: 'Bakery', color: Colors.pink),
      CategoryItem(icon: Icons.egg, name: 'Dairy', color: Colors.yellow),
      CategoryItem(icon: Icons.restaurant, name: 'Snacks', color: Colors.red),
    ];
  }

  static List<ProductItem> getPopularProducts() {
    return [
      ProductItem(
        name: 'Fresh Mango',
        price: '\$4.99',
        image: 'assets/mango.jpeg',
        rating: 4.5,
        isFavorite: false,
      ),
      ProductItem(
        name: 'Organic Banana',
        price: '\$2.99',
        image: 'assets/mango.jpeg',
        rating: 4.3,
        isFavorite: true,
      ),
      ProductItem(
        name: 'Sweet Apple',
        price: '\$3.49',
        image: 'assets/mango.jpeg',
        rating: 4.7,
        isFavorite: false,
      ),
      ProductItem(
        name: 'Fresh Orange',
        price: '\$5.99',
        image: 'assets/mango.jpeg',
        rating: 4.2,
        isFavorite: false,
      ),
    ];
  }
}
