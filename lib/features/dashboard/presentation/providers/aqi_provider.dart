import 'package:flutter_riverpod/flutter_riverpod.dart';

// Mock Data Provider for Demo
final aqiDataProvider = Provider<Map<String, dynamic>>((ref) {
  return {
    'aqi': 145.0, // Sensitive Groups
    'pm25': 55.4,
    'co': 4.2,
    'temp': 26.5,
    'humidity': 65.0,
  };
});
