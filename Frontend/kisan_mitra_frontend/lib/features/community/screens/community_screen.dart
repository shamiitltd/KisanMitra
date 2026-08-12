import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';
import 'package:kisan_mitra_frontend/features/community/providers/community_provider.dart';

class CommunityScreen extends ConsumerStatefulWidget {
  const CommunityScreen({super.key});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen> {
  final authorController = TextEditingController(text: 'Farmer Friend');
  final roleController = TextEditingController(text: 'Progressive Farmer');
  final contentController = TextEditingController();
  String selectedCategory = 'General';

  void _showAddPostModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Create Community Post',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white70),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: authorController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Your Name',
                  labelStyle: const TextStyle(color: AppTheme.textMuted),
                  filled: true,
                  fillColor: AppTheme.bgColor,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                dropdownColor: AppTheme.surface,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Category',
                  labelStyle: const TextStyle(color: AppTheme.textMuted),
                  filled: true,
                  fillColor: AppTheme.bgColor,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                items: ['General', 'Irrigation', 'Pest Control', 'Seeds', 'Advisory'].map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => selectedCategory = val);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                style: const TextStyle(color: Colors.white),
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Share your farming update, query or advice...',
                  labelStyle: const TextStyle(color: AppTheme.textMuted),
                  filled: true,
                  fillColor: AppTheme.bgColor,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    if (contentController.text.trim().isEmpty) return;
                    final success = await ref.read(communityProvider.notifier).addPost(
                          authorController.text.trim(),
                          roleController.text.trim(),
                          contentController.text.trim(),
                          selectedCategory,
                        );
                    if (context.mounted) {
                      Navigator.pop(context);
                      contentController.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(success ? 'Post published to Kisan DB!' : 'Failed to publish post.'),
                          backgroundColor: success ? AppTheme.accent : AppTheme.danger,
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.send),
                  label: const Text('Post to Community DB'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final communityState = ref.watch(communityProvider);

    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Kisan Community', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddPostModal,
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.add_comment, color: Colors.black),
        label: const Text('New Post', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stories Carousel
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

            // Forum Posts Feed from DB
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Discussion Forum (Live DB)', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.refresh, color: AppTheme.primary, size: 20),
                  onPressed: () => ref.read(communityProvider.notifier).loadPosts(),
                ),
              ],
            ),
            const SizedBox(height: 12),

            communityState.when(
              loading: () => const Center(child: CircularProgressIndicator(color: AppTheme.primary)),
              error: (err, _) => Center(child: Text('Error loading posts: $err', style: const TextStyle(color: AppTheme.danger))),
              data: (posts) {
                if (posts.isEmpty) {
                  return const Center(child: Text('No community posts found. Be the first to post!', style: TextStyle(color: AppTheme.textMuted)));
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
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
                                backgroundColor: AppTheme.primary.withValues(alpha: 0.2),
                                child: Text(
                                  post['author_name'][0],
                                  style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          post['author_name'],
                                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                                        ),
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                          decoration: BoxDecoration(
                                            color: AppTheme.accent.withValues(alpha: 0.15),
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            post['author_role'] ?? 'Farmer',
                                            style: const TextStyle(color: AppTheme.accent, fontSize: 9),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      post['category'] ?? 'General',
                                      style: const TextStyle(color: AppTheme.textMuted, fontSize: 10),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(post['content'], style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.4)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  ref.read(communityProvider.notifier).toggleLike(post['id'].toString());
                                },
                                child: Row(
                                  children: [
                                    const Icon(Icons.favorite, color: AppTheme.danger, size: 18),
                                    const SizedBox(width: 4),
                                    Text('${post['likes_count']}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 20),
                              Row(
                                children: [
                                  const Icon(Icons.mode_comment_outlined, color: AppTheme.primary, size: 18),
                                  const SizedBox(width: 4),
                                  Text('${post['comments_count']}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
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
}
