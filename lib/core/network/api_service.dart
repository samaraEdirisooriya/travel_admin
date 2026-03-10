import 'package:dio/dio.dart';

class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'http://127.0.0.1:8000', // Localhost for python backend
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Logging interceptor for debugging
    _dio.interceptors.add(
      LogInterceptor(responseBody: true, requestBody: true),
    );
  }

  /// Calculates quotation logic using the Backend matrix
  Future<Map<String, dynamic>> calculateQuotation({
    required String eventType,
    required int pax,
    required int nights,
    required String packageTier,
    required List<String> destinations,
  }) async {
    try {
      final response = await _dio.post(
        '/calculate',
        data: {
          'event_type': eventType,
          'pax': pax,
          'nights': nights,
          'package_tier': packageTier,
          'destinations': destinations,
        },
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception('Failed to calculate quotation: ${e.message}');
    }
  }

  /// Generates a PDF proposal from the backend
  Future<String> generatePdf(String quotationId) async {
    try {
      final response = await _dio.post(
        '/generate-pdf',
        queryParameters: {'quotation_id': quotationId},
      );
      return response.data['pdf_url'];
    } on DioException catch (e) {
      throw Exception('Failed to generate PDF: ${e.message}');
    }
  }

  /// Fetches an AI generated summary for the proposal from Cloudflare Workers AI
  Future<String> getAiSummary(String parameters) async {
    try {
      final response = await _dio.get(
        '/api/ai-match',
        queryParameters: {'prompt': parameters},
      );
      return response.data['result'];
    } on DioException catch (e) {
      throw Exception('Failed to fetch AI summary: ${e.message}');
    }
  }
}

// Global instance (Consider using GetIt in a real project)
final apiService = ApiService();
