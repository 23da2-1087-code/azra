import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.description,
  });
}

// Sample products for Phase 1 (no Firebase yet)
List<Product> featuredProducts = [
  Product(
    id: '1',
    name: 'Casual White T-Shirt',
    price: 799.99,
    imageUrl: 'https://via.placeholder.com/150',
    category: 'Men',
    description: 'Comfortable cotton t-shirt for everyday wear.',
  ),
  Product(
    id: '2',
    name: 'Slim Fit Jeans',
    price: 599.99,
    imageUrl: 'https://via.placeholder.com/150',
    category: 'Men',
    description: 'Stretchable slim fit jeans.',
  ),
  Product(
    id: '3',
    name: 'Floral Summer Dress',
    price: 499.99,
    imageUrl: 'https://via.placeholder.com/150',
    category: 'Women',
    description: 'Light and airy summer dress.',
  ),
  Product(
    id: '4',
    name: 'Leather Jacket',
    price: 1299.99,
    imageUrl: 'https://via.placeholder.com/150',
    category: 'Men',
    description: 'Genuine leather jacket.',
  ),
];

List<Product> allProducts = featuredProducts;