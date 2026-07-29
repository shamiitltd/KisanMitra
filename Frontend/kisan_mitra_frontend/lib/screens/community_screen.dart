import 'package:flutter/material.dart';
import '../utils/theme.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Kisan Community', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stories / Agri-Reels Carousel
            const Text('Agri Stories & Reels', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildStoryBubble('Organic Tips', Icons.eco, AppTheme.accent),
                  _buildStoryBubble('Wheat Harvest', Icons.grain, AppTheme.primary),
                  _buildStoryBubble('Drone Spray', Icons.flight, Colors.lightBlue),
                  _buildStoryBubble('Govt Schemes', Icons.account_balance, Colors.amber),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Forum Posts Feed
            const Text('Discussion Forum', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildPostCard(
              author: 'Gurpreet Singh',
              badge: 'Progressive Farmer',
              time: '2h ago',
              content: 'Tried drip fertigation for Cotton crop this season! Saved nearly 40% water compared to flood irrigation and crop yield is looking dense.',
              likes: 42,
              comments: 9,
            ),
            _buildPostCard(
              author: 'Dr. Anita Sharma',
              badge: 'KVK Agronomist',
              time: '5h ago',
              content: 'Advisory for North India: Expect light rainfall over the next 48 hours. Postpone pesticide sprays until soil moisture stabilizes.',
              likes: 128,
              comments: 24,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.primary,
        child: const Icon(Icons.add_comment, color: Colors.black),
      ),
    );
  }

  Widget _buildStoryBubble(String title, IconData icon, Color color) {
    return Container(
      width: 75,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 2),
              color: AppTheme.surfaceElevated,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 10),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  Widget _buildPostCard({
    required String author,
    required String badge,
    required String time,
    required String content,
    required int likes,
    required int comments,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppTheme.primary.withOpacity(0.2),
                child: Text(author[0], style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(author, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(badge, style: const TextStyle(color: AppTheme.accent, fontSize: 9)),
                      ),
                    ],
                  ),
                  Text(time, style: const TextStyle(color: AppTheme.textMuted, fontSize: 10)),
                ],
              )
            ],
          ),
          const SizedBox(height: 10),
          Text(content, style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.4)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.favorite_border, color: AppTheme.danger, size: 16),
              const SizedBox(width: 4),
              Text('$likes', style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
              const SizedBox(width: 16),
              const Icon(Icons.mode_comment_outlined, color: AppTheme.primary, size: 16),
              const SizedBox(width: 4),
              Text('$comments', style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
            ],
          )
        ],
      ),
    );
  }
}
