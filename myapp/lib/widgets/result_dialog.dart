import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../models/product_data.dart';

/// Shared utility for displaying form submission results.
/// Accepts either UserData or ProductData and renders key/value pairs.
class ResultDialog {
  static void show(BuildContext context, dynamic data) {
    Map<String, String> details;

    // Determine mapping based on runtime type.
    if (data is UserData) {
      details = data.toMap();
    } else if (data is ProductData) {
      details = data.toMap();
    } else {
      details = {'Error': 'Unknown data type'};
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Form Result'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: details.entries
                .map((entry) => Text('${entry.key}: ${entry.value}'))
                .toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
