import 'dart:async';

import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiController {
  // Set the production API endpoint at build time with --dart-define=API_BASE_URL=https://your-api.example.com
  // Keeping this empty by default prevents shipping a fake placeholder URL.
  final String baseUrl = const String.fromEnvironment('API_BASE_URL');

  Uri _buildUri(String endpoint) {
    if (baseUrl.isEmpty) {
      throw StateError('VYRO server is not configured. Set API_BASE_URL when building the app.');
    }
    final normalizedBase = baseUrl.replaceFirst(RegExp(r'/+
  }

  Future<dynamic> get(String endpoint) async {
    final url = _buildUri(endpoint);
    print('REQUEST: GET $url');

    try {
      final response = await http.get(url);

      print('RESPONSE: ${response.statusCode} $url');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        //   print(response.body);
        return jsonDecode(response.body);
      } else {
        throw Exception('API Error: ${response.body}');
      }
    } catch (e) {
      print('GET Error: $e');
      rethrow;
    }
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final url = _buildUri(endpoint);
    print('REQUEST: POST $url');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      print('RESPONSE: ${response.statusCode} $url');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        throw Exception('API Error: ${response.body}');
      }
    } catch (e) {
      print('POST Error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> postT(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      print('REQUEST: POST $baseUrl$endpoint');
      print('DATA: $data');

      final response = await http
          .post(
            _buildUri(endpoint),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(data),
          )
          .timeout(
            Duration(seconds: 15),
            onTimeout: () {
              print('API timeout after 15 seconds');
              throw TimeoutException('Request timeout');
            },
          );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        return {
          'success': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } on TimeoutException catch (e) {
      print('Timeout: $e');
      return null;
    } catch (e) {
      print('API Error: $e');
      return null;
    }
  }

  Future<dynamic> patch(String endpoint, Map<String, dynamic> data) async {
    final url = _buildUri(endpoint);

    try {
      final response = await http.patch(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        throw Exception('API Error: ${response.body}');
      }
    } catch (e) {
      print('PATCH Error: $e');
      rethrow;
    }
  }
}
), '');
    final normalizedEndpoint = endpoint.startsWith('/') ? endpoint : '/$endpoint';
    final uri = Uri.parse('$normalizedBase$normalizedEndpoint');
    if (uri.scheme != 'https' && uri.scheme != 'http') {
      throw StateError('API_BASE_URL must start with http:// or https://');
    }
    return uri;
  }

  Future<dynamic> get(String endpoint) async {
    final url = _buildUri(endpoint);
    print('REQUEST: GET $url');

    try {
      final response = await http.get(url);

      print('RESPONSE: ${response.statusCode} $url');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        //   print(response.body);
        return jsonDecode(response.body);
      } else {
        throw Exception('API Error: ${response.body}');
      }
    } catch (e) {
      print('GET Error: $e');
      rethrow;
    }
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final url = _buildUri(endpoint);
    print('REQUEST: POST $url');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      print('RESPONSE: ${response.statusCode} $url');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        throw Exception('API Error: ${response.body}');
      }
    } catch (e) {
      print('POST Error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> postT(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      print('REQUEST: POST $baseUrl$endpoint');
      print('DATA: $data');

      final response = await http
          .post(
            _buildUri(endpoint),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(data),
          )
          .timeout(
            Duration(seconds: 15),
            onTimeout: () {
              print('API timeout after 15 seconds');
              throw TimeoutException('Request timeout');
            },
          );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        return {
          'success': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } on TimeoutException catch (e) {
      print('Timeout: $e');
      return null;
    } catch (e) {
      print('API Error: $e');
      return null;
    }
  }

  Future<dynamic> patch(String endpoint, Map<String, dynamic> data) async {
    final url = _buildUri(endpoint);

    try {
      final response = await http.patch(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else {
        throw Exception('API Error: ${response.body}');
      }
    } catch (e) {
      print('PATCH Error: $e');
      rethrow;
    }
  }
}
