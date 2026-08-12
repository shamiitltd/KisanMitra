import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String selectedCrop = 'Paddy (Basmati)';
  double acres = 1.0;
  
  // Results in 45kg bags
  double get ureaBags => acres * 2.2;
  double get dapBags => acres * 1.1;
  double get mopBags => acres * 0.8;
  double get nanoUreaBottles => acres * 2.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Fertilizer NPK Calculator', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Inputs Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.surfaceBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select Crop Type', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                  const SizedBox(height: 6),
                  DropdownButton<String>(
                    value: selectedCrop,
                    isExpanded: true,
                    dropdownColor: AppTheme.surface,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    items: const [
                      DropdownMenuItem(value: 'Paddy (Basmati)', child: Text('Paddy (Basmati)')),
                      DropdownMenuItem(value: 'Wheat (HD-2967)', child: Text('Wheat (HD-2967)')),
                      DropdownMenuItem(value: 'Sugarcane', child: Text('Sugarcane')),
                      DropdownMenuItem(value: 'Cotton', child: Text('Cotton')),
                      DropdownMenuItem(value: 'Tomatoes / Vegetables', child: Text('Tomatoes / Vegetables')),
                    ],
                    onChanged: (val) => setState(() => selectedCrop = val ?? selectedCrop),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Field Area (Acres):', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text('${acres.toStringAsFixed(1)} Acres', style: const TextStyle(color: AppTheme.primary, fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Slider(
                    value: acres,
                    min: 0.5,
                    max: 20.0,
                    divisions: 39,
                    activeColor: AppTheme.primary,
                    onChanged: (val) => setState(() => acres = val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Recommended Dosage & Bag Requirement', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            _buildBagResultTile('Urea (Nitrogen 46%)', '${ureaBags.toStringAsFixed(1)} Bags (45kg)', Icons.sanitizer, Colors.lightGreen),
            _buildBagResultTile('DAP (Phosphorus 46%)', '${dapBags.toStringAsFixed(1)} Bags (50kg)', Icons.grain, Colors.amber),
            _buildBagResultTile('MOP (Potassium 60%)', '${mopBags.toStringAsFixed(1)} Bags (50kg)', Icons.eco, Colors.orange),
            _buildBagResultTile('IFFCO Nano Urea Liquid', '${nanoUreaBottles.toStringAsFixed(0)} Bottles (500ml)', Icons.science, AppTheme.accent),

            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppTheme.primary, size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Tip: Replacing 1 bag of conventional Urea with 1 bottle of Nano Urea saves ₹200 and prevents soil acidification.',
                      style: TextStyle(color: AppTheme.primary, fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBagResultTile(String title, String qty, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.surfaceBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          Text(qty, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}
