import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisan_mitra_frontend/core/network/api_service.dart';

class CommunityNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
  CommunityNotifier() : super(const AsyncValue.loading()) {
    loadPosts();
  }

  String _currentCategory = 'All';

  Future<void> loadPosts({String? category}) async {
    if (category != null) _currentCategory = category;
    state = const AsyncValue.loading();
    try {
      final data = await ApiService.fetchPosts(category: _currentCategory);
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> addPost(String author, String role, String content, String category) async {
    final postData = {
      'author_name': author,
      'author_role': role,
      'content': content,
      'category': category,
    };
    final newPost = await ApiService.createPost(postData);
    if (newPost != null) {
      await loadPosts();
      return true;
    }
    return false;
  }

  Future<void> toggleLike(String postId) async {
    await ApiService.likePost(postId);
    await loadPosts();
  }
}

final communityProvider = StateNotifierProvider<CommunityNotifier, AsyncValue<List<dynamic>>>((ref) {
  return CommunityNotifier();
});
