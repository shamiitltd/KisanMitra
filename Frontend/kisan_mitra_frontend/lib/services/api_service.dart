import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api/v1';

  // Fetch Farms
  static Future<List<dynamic>> fetchFarms() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/farms')).timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (_) {
      // Fallback offline data
    }
    return [
      {
        'id': 'farm-001',
        'name': 'Green Acres - Field A',
        'location': 'Ludhiana, Punjab',
        'area_acres': 4.5,
        'active_crop': 'Paddy (Basmati)',
        'soil_health_score': 88,
        'irrigation_type': 'Drip System'
      },
      {
        'id': 'farm-002',
        'name': 'Surya Organic Farm',
        'location': 'Karnal, Haryana',
        'area_acres': 2.8,
        'active_crop': 'Sugarcane',
        'soil_health_score': 76,
        'irrigation_type': 'Canal & Sprinkler'
      }
    ];
  }

  // Fetch Marketplace Products
  static Future<List<dynamic>> fetchProducts({String? category}) async {
    try {
      final url = category != null ? '$baseUrl/market/products?category=$category' : '$baseUrl/market/products';
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (_) {}
    return [
      {
        'id': 'prod-1',
        'title': 'Pusa Basmati 1509 Seeds',
        'category': 'seeds',
        'price': 1250.0,
        'unit': '25kg bag',
        'seller_name': 'IARI Certified Seeds',
        'rating': 4.9,
        'badge': 'Top Seller',
        'description': 'High yielding aromatic paddy seeds certified by IARI'
      },
      {
        'id': 'prod-2',
        'title': 'Nano Urea Liquid (500ml)',
        'category': 'fertilizer',
        'price': 240.0,
        'unit': 'bottle',
        'seller_name': 'IFFCO Official Store',
        'rating': 4.8,
        'badge': 'Govt Subsidy',
        'description': 'Eco-friendly foliar nitrogen spray replacing 1 bag of conventional urea'
      },
      {
        'id': 'prod-3',
        'title': 'Mahindra 575 DI Tractor',
        'category': 'rentals',
        'price': 800.0,
        'unit': 'per hour',
        'seller_name': 'Rajesh Agri Services',
        'rating': 4.7,
        'badge': 'Verified Owner',
        'description': '45 HP diesel tractor equipped with heavy rotavator'
      }
    ];
  }

  // AI Crop Scanner
  static Future<Map<String, dynamic>> analyzeCropScan() async {
    try {
      final response = await http.post(Uri.parse('$baseUrl/scans/analyze')).timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (_) {}
    return {
      'crop_name': 'Wheat / Paddy',
      'diagnosis': 'Yellow Rust (Puccinia striiformis)',
      'severity': 'Moderate',
      'confidence_score': 96.4,
      'pathogen': 'Fungal Spores',
      'symptoms': 'Yellow stripe pustules observed on upper leaf blade surface.',
      'treatment_steps': [
        'Spray Propiconazole 25 EC @ 1 ml/litre water immediately.',
        'Maintain proper drainage to reduce micro-humidity in field.',
        'Avoid excessive nitrogen fertilizer application.'
      ]
    };
  }

  // Fetch Financial Schemes
  static Future<List<dynamic>> fetchFintechSchemes() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/fintech/schemes')).timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (_) {}
    return [
      {
        'id': 'sch-1',
        'title': 'PM-Kisan Samman Nidhi',
        'category': 'Direct Benefit Transfer',
        'benefit': '₹6,000 / year (3 equal installments)',
        'provider': 'Government of India',
        'eligibility': 'Small and marginal farmers holding cultivable land'
      },
      {
        'id': 'sch-2',
        'title': 'Kisan Credit Card (KCC)',
        'category': 'Agricultural Credit',
        'benefit': 'Short-term loans up to ₹3,000,000 at 4% effective interest',
        'provider': 'NABARD & Partner Banks',
        'eligibility': 'Individual/Joint borrowers, Tenant farmers, Self Help Groups'
      }
    ];
  }
}
