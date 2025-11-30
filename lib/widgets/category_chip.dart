import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryChip extends StatelessWidget {
  final Category category;

  const CategoryChip({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Text(category.emoji),
      label: Text(category.name),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}


