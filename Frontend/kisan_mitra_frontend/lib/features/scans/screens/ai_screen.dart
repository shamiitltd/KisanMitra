import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class AiScreen extends StatelessWidget {
  const AiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Kisan AI Assistant', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  _buildMessageBubble('Hello Gurpreet! I am Kisan AI, your agricultural assistant. Ask me anything about crop diseases, weather, fertilizer doses, or Mandi rates.', isAi: true),
                  _buildMessageBubble('What is the best pesticide for Yellow Rust in Basmati Wheat?', isAi: false),
                  _buildMessageBubble('For Yellow Rust (Puccinia striiformis), spray Propiconazole 25 EC @ 1 ml per litre of water (200 ml in 200L water per acre). Ensure good coverage on leaves.', isAi: true),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Ask Kisan AI in Hindi, Punjabi, English...',
                      hintStyle: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
                      filled: true,
                      fillColor: AppTheme.surface,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: AppTheme.primary,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.black, size: 20),
                    onPressed: () {},
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(String text, {required bool isAi}) {
    return Align(
      alignment: isAi ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        constraints: const BoxConstraints(maxWidth: 280),
        decoration: BoxDecoration(
          color: isAi ? AppTheme.surfaceElevated : AppTheme.primary.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isAi ? AppTheme.surfaceBorder : AppTheme.primary),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 12, height: 1.4)),
      ),
    );
  }
}
