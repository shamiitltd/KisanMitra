import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/features/farms/models/farm_model.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class FarmCard extends StatelessWidget {
  final FarmModel farm;

  const FarmCard({super.key, required this.farm});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(left: 24, bottom: 32),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.surfaceBorder),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.spa, color: AppTheme.primary, size: 28),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: farm.isWarning ? AppTheme.primary.withValues(alpha: 0.15) : AppTheme.accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text('${farm.score}%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: farm.isWarning ? AppTheme.primary : AppTheme.accent)),
              )
            ],
          ),
          const SizedBox(height: 12),
          Text(farm.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 2),
          Text(farm.subText, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          const SizedBox(height: 8),
          Text(farm.crop, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: farm.isWarning ? AppTheme.primary : Colors.white)),
          const SizedBox(height: 12),
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF222222),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: farm.score / 100,
              child: Container(
                decoration: BoxDecoration(
                  color: farm.isWarning ? AppTheme.primary : AppTheme.accent,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
