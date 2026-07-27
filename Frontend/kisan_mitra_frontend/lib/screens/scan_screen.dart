import 'package:flutter/material.dart';
import '../utils/theme.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Crop Doctor'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: AppTheme.primary, width: 2),
              ),
              child: const Icon(Icons.document_scanner, size: 80, color: AppTheme.primary),
            ),
            const SizedBox(height: 24),
            const Text('Tap to Scan Plant', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 8),
            const Text('Get instant disease detection and remedies', style: TextStyle(fontSize: 14, color: AppTheme.textMuted)),
          ],
        ),
      ),
    );
  }
}
