import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/models/weather_model.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: const Color(0xFF121212),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFF262626)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Top Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(weather.location, style: const TextStyle(color: AppTheme.textMuted, fontSize: 13)),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(weather.temp, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                        const Text('°C', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: AppTheme.primary)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('⛅ ${weather.description}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Icon(Icons.cloud, size: 48, color: Colors.white), // Placeholder for image
                    const SizedBox(height: 6),
                    Text('💧 ${weather.humidity}', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                    Text('💨 ${weather.wind}', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                    Text('👁 ${weather.visibility}', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Summary
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF262626)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.bolt, color: AppTheme.primary, size: 16),
                      const SizedBox(width: 6),
                      Text(weather.summaryTitle, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.primary)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(weather.summaryDesc, style: const TextStyle(fontSize: 12, height: 1.4, color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Forecast
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: weather.forecast.map((f) {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                  decoration: BoxDecoration(
                    color: f.isAlert ? AppTheme.danger.withValues(alpha: 0.08) : Colors.white.withValues(alpha: 0.02),
                    border: Border.all(color: f.isAlert ? AppTheme.danger.withValues(alpha: 0.3) : const Color(0xFF262626)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(f.day, style: TextStyle(fontSize: 12, color: f.isAlert ? AppTheme.danger : AppTheme.textMuted)),
                      const SizedBox(height: 6),
                      Icon(Icons.wb_cloudy, size: 18, color: f.isAlert ? AppTheme.danger : (f.day == 'Tue' ? AppTheme.primary : Colors.white)),
                      const SizedBox(height: 6),
                      Text(f.temp, style: TextStyle(color: f.isAlert ? AppTheme.danger : Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Alert
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.danger.withValues(alpha: 0.1),
                border: Border.all(color: AppTheme.danger.withValues(alpha: 0.2)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning, color: AppTheme.danger, size: 16),
                  const SizedBox(width: 10),
                  Expanded(child: Text(weather.alertMsg, style: const TextStyle(fontSize: 12, height: 1.4, color: AppTheme.danger))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
