import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiController {
  // Configure the production URL with --dart-define=API_BASE_URL=https://api.example.com
  final String baseUrl = const String.fromEnvironment('API_BASE_URL');

  Uri _buildUri(String endpoint) {
    if (baseUrl.trim().isEmpty) {
      throw StateError(
        'VYRO server is not configured. Set API_BASE_URL when building the app.',
      );
    }

    final normalizedBase = baseUrl.trim().replaceFirst(RegExp(r'/+$'), '');
    final normalizedEndpoint =
        endpoint.startsWith('/') ? endpoint : '/$endpoint';
    final uri = Uri.parse(normalizedBase + normalizedEndpoint);

    if (uri.scheme != 'https' && uri.scheme != 'http') {
      throw StateError('API_BASE_URL must start with http:// or https://');
    }
    return uri;
  }

  Future<dynamic> get(String endpoint) async {
    final url = _buildUri(endpoint);
    final response = await http.get(url).timeout(const Duration(seconds: 20));

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    }
    throw Exception('API Error: ' +
        response.statusCode.toString() +
        ' ' +
        response.body);
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final response = await http
        .post(
          _buildUri(endpoint),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    }
    throw Exception('API Error: ' +
        response.statusCode.toString() +
        ' ' +
        response.body);
  }

  Future<Map<String, dynamic>?> postT(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await http
          .post(
            _buildUri(endpoint),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(data),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(response.body);
        return decoded is Map<String, dynamic> ? decoded : null;
      }

      return {
        'success': false,
        'message': 'Server error: ' + response.statusCode.toString(),
      };
    } on TimeoutException {
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<dynamic> patch(String endpoint, Map<String, dynamic> data) async {
    final response = await http
        .patch(
          _buildUri(endpoint),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(data),
        )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    }
    throw Exception('API Error: ' +
        response.statusCode.toString() +
        ' ' +
        response.body);
  }
}
