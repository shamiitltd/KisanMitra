import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class CultScreen extends StatelessWidget {
  const CultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Crop Cultivation Guide', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCultCard('Paddy (Basmati 1509)', 'Kharif Crop', '120 Days', 'Recommended Seed Rate: 8-10 kg/acre'),
          _buildCultCard('Wheat (HD-3086)', 'Rabi Crop', '140 Days', 'Recommended Seed Rate: 40 kg/acre'),
          _buildCultCard('Sugarcane (Co-0238)', 'Annual Crop', '360 Days', 'Setts Rate: 35,000 buds/acre'),
        ],
      ),
    );
  }

  Widget _buildCultCard(String title, String season, String duration, String seedRate) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppTheme.accent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(season, style: const TextStyle(color: AppTheme.accent, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text('Duration: $duration', style: const TextStyle(color: AppTheme.primary, fontSize: 12)),
          const SizedBox(height: 4),
          Text(seedRate, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}
