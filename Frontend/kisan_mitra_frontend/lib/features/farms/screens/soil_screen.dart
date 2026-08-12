import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class SoilScreen extends StatelessWidget {
  const SoilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Soil Health & NPK Metrics', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Overall Soil Score Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.accent),
              ),
              child: Column(
                children: [
                  const Text('Soil Health Rating', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('88', style: TextStyle(color: AppTheme.accent, fontSize: 44, fontWeight: FontWeight.bold)),
                      Text('/100', style: TextStyle(color: AppTheme.textMuted, fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text('Optimal Fertility Status', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () => context.push('/calculator'),
                    icon: const Icon(Icons.calculate, size: 16),
                    label: const Text('Calculate Fertilizer Dose'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('NPK & Soil Analysis', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            _buildMetricTile('Nitrogen (N)', '145 ppm', 0.75, AppTheme.accent, 'Optimal for Paddy/Wheat'),
            _buildMetricTile('Phosphorus (P)', '48 ppm', 0.60, Colors.amber, 'Moderate - Add DAP before sowing'),
            _buildMetricTile('Potassium (K)', '215 ppm', 0.85, AppTheme.accent, 'High - Excellent root support'),
            _buildMetricTile('pH Level', '6.8 pH', 0.68, AppTheme.accent, 'Slightly acidic (Ideal: 6.5 - 7.5)'),
            _buildMetricTile('Soil Moisture', '64 %', 0.64, Colors.lightBlue, 'Good retention - Drip recommended'),
            _buildMetricTile('Organic Carbon', '2.5 %', 0.50, Colors.orange, 'Can be improved with Farmyard Manure'),

            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceElevated,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.surfaceBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('AI Agronomist Recommendation', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 14)),
                  SizedBox(height: 8),
                  Text(
                    'Your soil shows optimal Nitrogen and Potassium levels. To boost Phosphorus absorption for Basmati Paddy, apply 50kg/acre DAP during field preparation. Consider foliar spray of Nano Urea at 30 DAT.',
                    style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile(String label, String value, double progress, Color color, String note) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
              Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppTheme.surfaceElevated,
            color: color,
            minHeight: 6,
          ),
          const SizedBox(height: 6),
          Text(note, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}
