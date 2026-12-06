import 'package:flutter/material.dart';

class MenuItem {
  String name;
  String category;
  double price;
  int quantity;
  IconData icon;

  MenuItem({
    required this.name,
    required this.category,
    required this.price,
    this.quantity = 0,
    required this.icon,
  });
}
