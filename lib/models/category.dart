import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;

  Category({required this.name, required this.icon});
}

List<Category> categories = [
  Category(name: 'Men', icon: Icons.man),
  Category(name: 'Dresses', icon: Icons.woman),
  Category(name: 'Gowns', icon: Icons.checkroom),
  Category(name: 'Ethnic', icon: Icons.auto_awesome),
  Category(name: 'Casual', icon: Icons.weekend),
  Category(name: 'Shoes', icon: Icons.shopping_bag),
  Category(name: 'Accessories', icon: Icons.watch),
  Category(name: 'Kids', icon: Icons.child_care),
];
