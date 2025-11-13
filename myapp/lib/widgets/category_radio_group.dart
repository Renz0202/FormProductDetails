import 'package:flutter/material.dart';

/// Reusable radio group widget for selecting a product category.
/// Mirrors the style of the gender selection widget and exposes
/// a simple callback when the selected category changes.
class CategoryRadioGroup extends StatelessWidget {
  final String selectedCategory; // Current selected category value.
  final Function(String) onChanged; // Callback to parent on selection change.

  const CategoryRadioGroup({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        // Each RadioListTile represents one selectable category.
        RadioListTile<String>(
          title: const Text('Electronics'),
          value: 'Electronics',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
        RadioListTile<String>(
          title: const Text('Furniture'),
          value: 'Furniture',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
        RadioListTile<String>(
          title: const Text('Clothing'),
          value: 'Clothing',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
      ],
    );
  }
}
