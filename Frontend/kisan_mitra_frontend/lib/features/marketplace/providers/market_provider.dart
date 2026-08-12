import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisan_mitra_frontend/core/network/api_service.dart';

class MarketNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
  MarketNotifier() : super(const AsyncValue.loading()) {
    loadProducts();
  }

  String _currentCategory = 'all';
  String _searchQuery = '';

  Future<void> loadProducts({String? category, String? search}) async {
    if (category != null) _currentCategory = category;
    if (search != null) _searchQuery = search;

    state = const AsyncValue.loading();
    try {
      final data = await ApiService.fetchProducts(category: _currentCategory, search: _searchQuery);
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> addProduct(Map<String, dynamic> productData) async {
    final newProd = await ApiService.createProduct(productData);
    if (newProd != null) {
      await loadProducts();
      return true;
    }
    return false;
  }

  Future<bool> removeProduct(String id) async {
    final success = await ApiService.deleteProduct(id);
    if (success) {
      await loadProducts();
    }
    return success;
  }
}

final marketProvider = StateNotifierProvider<MarketNotifier, AsyncValue<List<dynamic>>>((ref) {
  return MarketNotifier();
});
