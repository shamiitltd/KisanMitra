import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';
import 'package:kisan_mitra_frontend/core/network/api_service.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  bool isScanning = false;
  Map<String, dynamic>? scanResult;
  String selectedCrop = 'Paddy';

  Future<void> performScan() async {
    setState(() {
      isScanning = true;
      scanResult = null;
    });

    await Future.delayed(const Duration(seconds: 2));

    final scanData = {
      'crop_type': selectedCrop,
      'diagnosis': selectedCrop == 'Paddy' 
          ? 'Bacterial Leaf Blight (Xanthomonas oryzae)' 
          : 'Yellow Rust (Puccinia striiformis)',
      'severity': 'Moderate',
      'confidence': 95,
      'treatment_recommendation': 'Apply Copper Oxychloride (2.5g/L) + Streptocycline (0.5g/L). Maintain proper field drainage.'
    };

    // Save scan result to Database via Python FastAPI backend
    final savedScan = await ApiService.createScan(scanData);

    if (mounted) {
      setState(() {
        scanResult = savedScan ?? scanData;
        isScanning = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Scan saved to KisanMitra Database!'),
          backgroundColor: AppTheme.accent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('AI Crop Doctor', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Crop Selector Dropdown
            Row(
              children: [
                const Text('Select Crop: ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTheme.surfaceBorder),
                    ),
                    child: DropdownButton<String>(
                      value: selectedCrop,
                      dropdownColor: AppTheme.surfaceElevated,
                      underline: const SizedBox(),
                      isExpanded: true,
                      style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold),
                      items: ['Paddy', 'Wheat', 'Sugarcane', 'Tomatoes', 'Cotton'].map((crop) {
                        return DropdownMenuItem(value: crop, child: Text(crop));
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => selectedCrop = val);
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Viewfinder Simulator
            Container(
              height: 240,
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.primary, width: 1.5),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.center_focus_weak, size: 80, color: AppTheme.primary),
                  if (isScanning)
                    const Positioned.fill(
                      child: Center(
                        child: CircularProgressIndicator(color: AppTheme.primary),
                      ),
                    ),
                  Positioned(
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Align $selectedCrop leaf in square frame',
                        style: const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: isScanning ? null : performScan,
              icon: const Icon(Icons.camera),
              label: Text(isScanning ? 'Analyzing Crop Leaf...' : 'Capture & Analyze Disease'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

            if (scanResult != null) ...[
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.accent),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            scanResult!['diagnosis'] ?? 'Disease Diagnosed',
                            style: const TextStyle(
                              color: AppTheme.primary,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.danger.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Severity: ${scanResult!['severity'] ?? 'Moderate'}',
                            style: const TextStyle(color: AppTheme.danger, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Crop: ${scanResult!['crop_type'] ?? selectedCrop} • Confidence: ${scanResult!['confidence'] ?? 95}%',
                      style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                    ),
                    const Divider(color: AppTheme.surfaceBorder, height: 20),
                    const Text('Recommended Treatment:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle, color: AppTheme.accent, size: 16),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            scanResult!['treatment_recommendation'] ?? 'Apply organic fungicide.',
                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
