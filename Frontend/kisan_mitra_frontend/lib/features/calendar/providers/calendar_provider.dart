import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisan_mitra_frontend/core/network/api_service.dart';

class CalendarNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
  CalendarNotifier() : super(const AsyncValue.loading()) {
    loadEvents();
  }

  Future<void> loadEvents() async {
    state = const AsyncValue.loading();
    try {
      final data = await ApiService.fetchCalendarEvents();
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> addEvent(String title, String date, String time, String type, String notes) async {
    final eventData = {
      'title': title,
      'date': date,
      'time': time,
      'event_type': type,
      'notes': notes,
      'is_completed': false,
    };
    final newEvent = await ApiService.createCalendarEvent(eventData);
    if (newEvent != null) {
      await loadEvents();
      return true;
    }
    return false;
  }

  Future<bool> removeEvent(String id) async {
    final success = await ApiService.deleteCalendarEvent(id);
    if (success) {
      await loadEvents();
    }
    return success;
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, AsyncValue<List<dynamic>>>((ref) {
  return CalendarNotifier();
});
