import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;

  Category({required this.name, required this.icon});
}

List<Category> categories = [
  Category(name: 'Men', icon: Icons.man),
  Category(name: 'Women', icon: Icons.woman),
  Category(name: 'Kids', icon: Icons.child_care),
  Category(name: 'Accessories', icon: Icons.watch),
  Category(name: 'Shoes', icon: Icons.shopping_bag),
];