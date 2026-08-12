import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class SellScreen extends StatefulWidget {
  const SellScreen({super.key});

  @override
  State<SellScreen> createState() => _SellScreenState();
}

class _SellScreenState extends State<SellScreen> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String category = 'produce';
  String price = '';
  String unit = 'per kg';
  String description = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Sell Produce / Equipment', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Item Title (e.g. Organic Wheat Grain)'),
                validator: (val) => val == null || val.isEmpty ? 'Title required' : null,
                onSaved: (val) => title = val ?? '',
              ),
              const SizedBox(height: 14),

              DropdownButtonFormField<String>(
                initialValue: category,
                dropdownColor: AppTheme.surface,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Category'),
                items: const [
                  DropdownMenuItem(value: 'produce', child: Text('Crop Produce')),
                  DropdownMenuItem(value: 'rentals', child: Text('Tractor / Equipment Rental')),
                  DropdownMenuItem(value: 'seeds', child: Text('Seeds')),
                  DropdownMenuItem(value: 'fertilizer', child: Text('Fertilizer / Pesticide')),
                ],
                onChanged: (val) => setState(() => category = val ?? 'produce'),
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration('Price (₹)'),
                      validator: (val) => val == null || val.isEmpty ? 'Price required' : null,
                      onSaved: (val) => price = val ?? '',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration('Unit (e.g. per quintal, per hr)'),
                      onSaved: (val) => unit = val ?? 'item',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              TextFormField(
                maxLines: 3,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Item Description / Quality Specs'),
                onSaved: (val) => description = val ?? '',
              ),
              const SizedBox(height: 20),

              // Upload Image Placeholder
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.surfaceBorder, style: BorderStyle.solid),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo, color: AppTheme.primary),
                    SizedBox(height: 4),
                    Text('Tap to upload photos of produce/machinery', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    _formKey.currentState?.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Listing Created & Live on Mandi Marketplace!')),
                    );
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(Icons.check),
                label: const Text('Post Listing on Marketplace'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
      filled: true,
      fillColor: AppTheme.surface,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.surfaceBorder)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.surfaceBorder)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.primary)),
    );
  }
}
