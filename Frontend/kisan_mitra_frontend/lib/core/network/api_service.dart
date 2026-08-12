import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Supports both Web/Desktop (localhost) and Android Emulator (10.0.2.2)
  static String baseUrl = 'http://localhost:8005/api/v1';

  // ------------------- FARMS & SOIL -------------------
  static Future<List<dynamic>> fetchFarms() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/farms')).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Fetch farms error: $e');
    }
    return [
      {
        'id': '11111111-1111-1111-1111-111111111111',
        'name': 'Green Acres - Field A',
        'location': 'Ludhiana, Punjab',
        'area_acres': 4.5,
        'active_crop': 'Paddy (Basmati)',
        'soil_health_score': 88,
        'irrigation_type': 'Drip System'
      },
      {
        'id': '22222222-2222-2222-2222-222222222222',
        'name': 'Surya Organic Farm',
        'location': 'Karnal, Haryana',
        'area_acres': 2.8,
        'active_crop': 'Sugarcane',
        'soil_health_score': 76,
        'irrigation_type': 'Canal & Sprinkler'
      }
    ];
  }

  static Future<Map<String, dynamic>?> createFarm(Map<String, dynamic> farmData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/farms'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(farmData),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Create farm error: $e');
    }
    return null;
  }

  static Future<bool> deleteFarm(String farmId) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/farms/$farmId'));
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Delete farm error: $e');
      return false;
    }
  }

  static Future<Map<String, dynamic>> fetchSoilMetrics(String farmId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/farms/$farmId/soil')).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Fetch soil metrics error: $e');
    }
    return {
      'farm_id': farmId,
      'nitrogen_ppm': 140,
      'phosphorus_ppm': 45,
      'potassium_ppm': 210,
      'ph_level': 6.8,
      'moisture_percent': 62,
      'organic_matter_percent': 2.4,
    };
  }

  // ------------------- MARKETPLACE -------------------
  static Future<List<dynamic>> fetchProducts({String? category, String? search}) async {
    try {
      String url = '$baseUrl/marketplace';
      List<String> queryParams = [];
      if (category != null && category != 'all') queryParams.add('category=$category');
      if (search != null && search.isNotEmpty) queryParams.add('search=${Uri.encodeComponent(search)}');
      if (queryParams.isNotEmpty) url += '?${queryParams.join('&')}';

      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Fetch products error: $e');
    }
    return [
      {
        'id': 'p1',
        'title': 'Pusa Basmati 1509 Seeds',
        'category': 'seeds',
        'price': 1250.0,
        'unit': '25kg bag',
        'seller_name': 'IARI Certified',
        'rating': 4.9,
        'badge': 'Top Rated',
        'description': 'High yielding aromatic paddy seeds certified by IARI'
      },
      {
        'id': 'p2',
        'title': 'Nano Urea Liquid (500ml)',
        'category': 'fertilizer',
        'price': 240.0,
        'unit': 'bottle',
        'seller_name': 'IFFCO',
        'rating': 4.8,
        'badge': 'Govt Subsidy',
        'description': 'Eco-friendly foliar nitrogen spray'
      },
      {
        'id': 'p3',
        'title': 'Mahindra 575 DI Tractor',
        'category': 'rentals',
        'price': 800.0,
        'unit': 'per hour',
        'seller_name': 'Rajesh Agri Services',
        'rating': 4.7,
        'badge': 'Verified Owner',
        'description': '45 HP tractor with rotavator attachment'
      },
      {
        'id': 'p4',
        'title': 'Fresh Organic Tomatoes',
        'category': 'produce',
        'price': 40.0,
        'unit': 'per kg',
        'seller_name': 'Green Valley Farm',
        'rating': 4.9,
        'badge': 'Organic',
        'description': 'Farm fresh Grade-A tomatoes'
      }
    ];
  }

  static Future<Map<String, dynamic>?> createProduct(Map<String, dynamic> productData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/marketplace'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(productData),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Create product error: $e');
    }
    return null;
  }

  static Future<bool> deleteProduct(String productId) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/marketplace/$productId'));
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Delete product error: $e');
      return false;
    }
  }

  // ------------------- CROP SCANS -------------------
  static Future<List<dynamic>> fetchScans() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/scans')).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Fetch scans error: $e');
    }
    return [
      {
        'id': 's1',
        'crop_type': 'Paddy',
        'diagnosis': 'Bacterial Leaf Blight (Xanthomonas oryzae)',
        'severity': 'Moderate',
        'confidence': 94,
        'treatment_recommendation': 'Apply Copper Oxychloride (2.5g/L) + Streptocycline (0.5g/L).'
      }
    ];
  }

  static Future<Map<String, dynamic>?> createScan(Map<String, dynamic> scanData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/scans'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(scanData),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Create scan error: $e');
    }
    return null;
  }

  // ------------------- COMMUNITY POSTS -------------------
  static Future<List<dynamic>> fetchPosts({String? category}) async {
    try {
      String url = '$baseUrl/community';
      if (category != null && category != 'All') url += '?category=$category';
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Fetch posts error: $e');
    }
    return [
      {
        'id': 'c1',
        'author_name': 'Gurpreet Singh',
        'author_role': 'Progressive Farmer',
        'content': 'Tried Drip Irrigation in Paddy this season. Water usage reduced by 35% with zero yield impact!',
        'category': 'Irrigation',
        'likes_count': 42,
        'comments_count': 12
      }
    ];
  }

  static Future<Map<String, dynamic>?> createPost(Map<String, dynamic> postData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/community'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(postData),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Create post error: $e');
    }
    return null;
  }

  static Future<Map<String, dynamic>?> likePost(String postId) async {
    try {
      final response = await http.post(Uri.parse('$baseUrl/community/$postId/like'));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Like post error: $e');
    }
    return null;
  }

  // ------------------- FINTECH & SCHEMES -------------------
  static Future<List<dynamic>> fetchFintechSchemes({String? category}) async {
    try {
      String url = '$baseUrl/fintech/schemes';
      if (category != null && category != 'All') url += '?category=$category';
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Fetch schemes error: $e');
    }
    return [
      {
        'id': 'f1',
        'title': 'PM-Kisan Samman Nidhi',
        'category': 'Subsidy',
        'max_benefit': '₹6,000 / year',
        'eligibility_criteria': 'Small and Marginal Farmers with cultivable land',
        'provider': 'Ministry of Agriculture'
      },
      {
        'id': 'f2',
        'title': 'Kisan Credit Card (KCC)',
        'category': 'Loan',
        'max_benefit': 'Up to ₹3,000,000 at 4% interest',
        'eligibility_criteria': 'Farmers, Tenant Farmers & SHGs',
        'provider': 'NABARD / Commercial Banks'
      }
    ];
  }

  // ------------------- CROP CALENDAR -------------------
  static Future<List<dynamic>> fetchCalendarEvents() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/calendar')).timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Fetch calendar events error: $e');
    }
    return [
      {
        'id': 'e1',
        'title': 'Drip Irrigation Phase 2',
        'date': '2026-08-12',
        'time': '08:00 AM',
        'event_type': 'Irrigation',
        'notes': 'Run drip pump for 45 mins in Field A',
        'is_completed': false
      },
      {
        'id': 'e2',
        'title': 'Nano Urea Foliar Spray',
        'date': '2026-08-15',
        'time': '10:00 AM',
        'event_type': 'Fertilization',
        'notes': '500ml per acre dilution in 200L water',
        'is_completed': false
      }
    ];
  }

  static Future<Map<String, dynamic>?> createCalendarEvent(Map<String, dynamic> eventData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/calendar'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(eventData),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Create calendar event error: $e');
    }
    return null;
  }

  static Future<bool> deleteCalendarEvent(String eventId) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/calendar/$eventId'));
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Delete calendar event error: $e');
      return false;
    }
  }
}
