import 'package:flutter/material.dart';
// Product registration form screen: collects product details and
// displays a summary dialog upon successful validation.
import '../models/product_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';
import '../widgets/category_radio_group.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  // Global key to validate and manage form state.
  final _formKey = GlobalKey<FormState>();
  // Controllers for text input fields.
  final _nameController = TextEditingController();
  final _serialController = TextEditingController();
  final _priceController = TextEditingController();
  // Track currently selected category (default: Electronics).
  String _selectedCategory = 'Electronics';

  @override
  void dispose() {
    _nameController.dispose();
    _serialController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _submitForm() {
    // Only proceed if all validators pass.
    if (_formKey.currentState!.validate()) {
      final productData = ProductData.fromControllers(
        name: _nameController.text,
        serial: _serialController.text,
        price: _priceController.text,
        category: _selectedCategory,
      );
      // Reuse shared dialog widget to present summary.
      ResultDialog.show(context, productData);
    }
  }

  // --- Validator helpers ---
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) return 'Please enter product name';
    return null;
  }

  String? _validateSerial(String? value) {
    if (value == null || value.isEmpty) return 'Please enter serial number';
    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.isEmpty) return 'Please enter product price';
    // Validate numeric and positive.
    final parsed = double.tryParse(value);
    if (parsed == null || parsed <= 0) {
      return 'Please enter a valid positive price';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Registration Form'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextFormField(
                controller: _nameController,
                labelText: 'Product Name',
                prefixIcon: Icons.shopping_bag,
                validator: _validateName,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: _serialController,
                labelText: 'Serial Number',
                prefixIcon: Icons.qr_code,
                validator: _validateSerial,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: _priceController,
                labelText: 'Price',
                prefixIcon: Icons.attach_money,
                keyboardType: TextInputType.number,
                validator: _validatePrice,
              ),
              const SizedBox(height: 16),
              // Category selection (radio group)
              CategoryRadioGroup(
                selectedCategory: _selectedCategory,
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              // Submit triggers validation & result dialog.
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Submit', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
