
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';

class ApiClient {
  ApiClient._();

  static final http.Client _client = http.Client();

  static Map<String, String> get _headers => {
        'Content-Type': ApiConstants.contentType,
        'Accept': ApiConstants.accept,
      };

  static Uri _buildUri(String endpoint) {
    return Uri.parse('${ApiConstants.baseUrl}$endpoint');
  }

  // GET request
  static Future<dynamic> get(String endpoint) async {
    try {
      final response = await _client
          .get(
            _buildUri(endpoint),
            headers: _headers,
          )
          .timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (error) {
      throw Exception('GET request failed: $error');
    }
  }

  // POST request
  static Future<dynamic> post(
    String endpoint, {
    required Map<String, dynamic> body,
  }) async {
    try {
      final response = await _client
          .post(
            _buildUri(endpoint),
            headers: _headers,
            body: jsonEncode(body),
          )
          .timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (error) {
      throw Exception('POST request failed: $error');
    }
  }

  // PUT request
  static Future<dynamic> put(
    String endpoint, {
    required Map<String, dynamic> body,
  }) async {
    try {
      final response = await _client
          .put(
            _buildUri(endpoint),
            headers: _headers,
            body: jsonEncode(body),
          )
          .timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (error) {
      throw Exception('PUT request failed: $error');
    }
  }

  // DELETE request
  static Future<dynamic> delete(String endpoint) async {
    try {
      final response = await _client
          .delete(
            _buildUri(endpoint),
            headers: _headers,
          )
          .timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } catch (error) {
      throw Exception('DELETE request failed: $error');
    }
  }

  // Handle server response
  static dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;

    if (response.body.isEmpty) {
      if (statusCode >= 200 && statusCode < 300) {
        return null;
      }
      throw Exception('Server error: HTTP $statusCode');
    }

    final dynamic decodedBody;

    try {
      decodedBody = jsonDecode(response.body);
    } catch (_) {
      throw Exception('Invalid response received from server.');
    }

    if (statusCode >= 200 && statusCode < 300) {
      return decodedBody;
    }

    final message = decodedBody is Map
        ? decodedBody['message'] ?? decodedBody['error']
        : null;

    throw Exception(
      message?.toString() ?? 'Request failed: HTTP $statusCode',
    );
  }

  // Close HTTP client when no longer needed
  static void close() {
    _client.close();
  }
}
