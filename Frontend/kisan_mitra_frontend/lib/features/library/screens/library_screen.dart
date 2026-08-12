import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Agri Knowledge Hub', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search pests, diseases, crop guides...',
                hintStyle: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                prefixIcon: const Icon(Icons.search, color: AppTheme.primary),
                filled: true,
                fillColor: AppTheme.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.surfaceBorder)),
              ),
            ),
            const SizedBox(height: 20),

            const Text('Popular Handbooks', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            _buildArticleCard(
              title: 'Integrated Pest Management for Basmati Paddy',
              category: 'Pest Control',
              readTime: '5 min read',
              summary: 'Learn biological control methods for yellow stem borer, brown planthopper, and sheath blight.',
              icon: Icons.bug_report,
              color: Colors.redAccent,
            ),
            _buildArticleCard(
              title: 'Zero Budget Natural Farming (ZBNF) Manual',
              category: 'Organic Farming',
              readTime: '8 min read',
              summary: 'How to prepare Jeevamrut, Beejamrut, and Neemashtra using indigenous cow dung and urine.',
              icon: Icons.eco,
              color: AppTheme.accent,
            ),
            _buildArticleCard(
              title: 'Drip & Sprinkler Micro-Irrigation Guide',
              category: 'Water Conservation',
              readTime: '6 min read',
              summary: 'Step-by-step guide to installing lateral drip lines and fertigation venturi injection systems.',
              icon: Icons.water_drop,
              color: Colors.cyan,
            ),
            _buildArticleCard(
              title: 'Government Subsidies & PM-Kusum Pump Scheme',
              category: 'Policy & Schemes',
              readTime: '4 min read',
              summary: 'Eligibility rules, online document checklist, and portal links for 60% solar pump subsidies.',
              icon: Icons.account_balance,
              color: Colors.amber,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArticleCard({
    required String title,
    required String category,
    required String readTime,
    required String summary,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.surfaceBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(category, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
                    Text(readTime, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 4),
                Text(summary, style: const TextStyle(color: Colors.white70, fontSize: 11, height: 1.3)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
