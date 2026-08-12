import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/features/community/models/post_model.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class CommPost extends StatelessWidget {
  final PostModel post;

  const CommPost({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.surfaceBorder),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFF064E3B),
                radius: 18,
                child: Text(post.authorInitials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(post.author, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(width: 6),
                        const Text('•', style: TextStyle(fontSize: 8, color: AppTheme.textMuted)),
                        const SizedBox(width: 6),
                        const Text('Follow', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Colors.blue)),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(post.timeLocation, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, color: AppTheme.textMuted, size: 18),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(post.imageUrl, height: 200, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 200, color: Colors.grey[900])),
          ),
          const SizedBox(height: 12),
          Text(post.content, style: const TextStyle(fontSize: 13, color: Colors.white, height: 1.4)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.accent.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.check_circle, color: AppTheme.accent, size: 14),
                    SizedBox(width: 6),
                    Text('Agronomist Reply', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.accent)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(post.expertReply, style: const TextStyle(fontSize: 13, color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: AppTheme.surfaceBorder),
          const SizedBox(height: 8),
          Row(
            children: [
              Row(children: [const Icon(Icons.favorite_border, size: 16, color: AppTheme.textMuted), const SizedBox(width: 6), Text('${post.likes}', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted))]),
              const SizedBox(width: 18),
              Row(children: [const Icon(Icons.chat_bubble_outline, size: 16, color: AppTheme.textMuted), const SizedBox(width: 6), Text('${post.comments} Answers', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted))]),
              const Spacer(),
              Row(children: const [Icon(Icons.share, size: 16, color: AppTheme.textMuted), SizedBox(width: 6), Text('Share', style: TextStyle(fontSize: 12, color: AppTheme.textMuted))]),
            ],
          )
        ],
      ),
    );
  }
}
