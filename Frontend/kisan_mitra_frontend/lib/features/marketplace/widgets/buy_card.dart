import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/features/marketplace/models/market_item_model.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class BuyCard extends StatelessWidget {
  final MarketItemModel item;

  const BuyCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.surfaceBorder),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A1A2E), Color(0xFF111111)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Icon(Icons.settings, size: 36, color: Color(0xFFA78BFA)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.badgeText.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: item.isNew ? AppTheme.accent.withValues(alpha: 0.2) : Colors.transparent,
                      border: Border.all(color: item.isNew ? AppTheme.accent.withValues(alpha: 0.3) : AppTheme.surfaceBorder),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      item.badgeText,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: item.isNew ? AppTheme.accent : AppTheme.textMuted,
                      ),
                    ),
                  ),
                Text(item.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                const SizedBox(height: 2),
                Text(item.meta, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(item.rating, style: const TextStyle(fontSize: 10, color: AppTheme.primary)),
                    const SizedBox(width: 4),
                    Text('(${item.reviews})', style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.price, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.shopping_cart_checkout, size: 16, color: Colors.black),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
