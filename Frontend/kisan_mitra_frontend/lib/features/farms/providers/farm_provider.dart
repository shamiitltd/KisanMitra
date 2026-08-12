import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisan_mitra_frontend/core/network/api_service.dart';

class FarmsNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
  FarmsNotifier() : super(const AsyncValue.loading()) {
    loadFarms();
  }

  Future<void> loadFarms() async {
    state = const AsyncValue.loading();
    try {
      final data = await ApiService.fetchFarms();
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> addFarm(String name, String location, double acres, String crop, String irrigation) async {
    final farmData = {
      'name': name,
      'location': location,
      'area_acres': acres,
      'active_crop': crop,
      'irrigation_type': irrigation,
      'soil_health_score': 85,
    };
    final newFarm = await ApiService.createFarm(farmData);
    if (newFarm != null) {
      await loadFarms();
      return true;
    }
    return false;
  }

  Future<bool> removeFarm(String id) async {
    final success = await ApiService.deleteFarm(id);
    if (success) {
      await loadFarms();
    }
    return success;
  }
}

final farmsProvider = StateNotifierProvider<FarmsNotifier, AsyncValue<List<dynamic>>>((ref) {
  return FarmsNotifier();
});

final soilMetricsProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, farmId) async {
  return await ApiService.fetchSoilMetrics(farmId);
});
