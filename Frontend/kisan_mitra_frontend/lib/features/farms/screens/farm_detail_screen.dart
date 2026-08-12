import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class FarmDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? farmData;

  const FarmDetailScreen({super.key, this.farmData});

  @override
  Widget build(BuildContext context) {
    final name = farmData?['name'] ?? 'Green Acres - Field A';
    final location = farmData?['location'] ?? 'Ludhiana, Punjab';
    final acres = farmData?['area_acres'] ?? 4.5;
    final crop = farmData?['active_crop'] ?? 'Paddy (Basmati 1509)';
    final score = farmData?['soil_health_score'] ?? 88;
    final irrigation = farmData?['irrigation_type'] ?? 'Drip System';

    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: Text(name, style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Farm Overview Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.surfaceBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 2),
                          Text(location, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Score $score/100',
                          style: const TextStyle(color: AppTheme.accent, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: AppTheme.surfaceBorder, height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDetailItem('Active Crop', crop, Icons.grass, AppTheme.primary),
                      _buildDetailItem('Field Area', '$acres Acres', Icons.square_foot, Colors.lightBlue),
                      _buildDetailItem('Irrigation', irrigation, Icons.water_drop, Colors.cyan),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Satellite Vegetation Mockup
            const Text('NDVI Vegetation Index Map', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              height: 160,
              decoration: BoxDecoration(
                color: const Color(0xFF1B2E1D),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.accent.withValues(alpha: 0.5)),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.map, color: AppTheme.accent, size: 48),
                      SizedBox(height: 8),
                      Text('High Crop Density (NDVI 0.82)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('Last satellite pass: 2 days ago', style: TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Quick Actions Bar for Farm
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/soil'),
                    icon: const Icon(Icons.analytics),
                    label: const Text('Soil Report'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.surfaceElevated,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/calendar'),
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Crop Schedule'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String title, String value, IconData icon, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 4),
            Text(title, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
          ],
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }
}
