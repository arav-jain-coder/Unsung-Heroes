import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/exceptions/app_exceptions.dart';

class ApiService {
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final _client = http.Client();
  String? _authToken;

  // Set auth token
  void setAuthToken(String token) {
    _authToken = token;
  }

  // Clear auth token
  void clearAuthToken() {
    _authToken = null;
  }

  // Get headers
  Map<String, String> _getHeaders({bool includeAuth = true}) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (includeAuth && _authToken != null) {
      headers['Authorization'] = 'Bearer $_authToken';
    }

    return headers;
  }

  // GET request
  Future<dynamic> get(
    String endpoint, {
    Map<String, String>? queryParams,
    bool includeAuth = true,
  }) async {
    try {
      var uri = Uri.parse(endpoint);
      
      if (queryParams != null && queryParams.isNotEmpty) {
        uri = uri.replace(queryParameters: queryParams);
      }

      final response = await _client.get(
        uri,
        headers: _getHeaders(includeAuth: includeAuth),
      );

      return _handleResponse(response);
    } catch (e) {
      throw NetworkException(message: 'Network error: ${e.toString()}');
    }
  }

  // POST request
  Future<dynamic> post(
    String endpoint, {
    Map<String, dynamic>? body,
    bool includeAuth = true,
  }) async {
    try {
      final response = await _client.post(
        Uri.parse(endpoint),
        headers: _getHeaders(includeAuth: includeAuth),
        body: body != null ? json.encode(body) : null,
      );

      return _handleResponse(response);
    } catch (e) {
      throw NetworkException(message: 'Network error: ${e.toString()}');
    }
  }

  // PUT request
  Future<dynamic> put(
    String endpoint, {
    Map<String, dynamic>? body,
    bool includeAuth = true,
  }) async {
    try {
      final response = await _client.put(
        Uri.parse(endpoint),
        headers: _getHeaders(includeAuth: includeAuth),
        body: body != null ? json.encode(body) : null,
      );

      return _handleResponse(response);
    } catch (e) {
      throw NetworkException(message: 'Network error: ${e.toString()}');
    }
  }

  // PATCH request
  Future<dynamic> patch(
    String endpoint, {
    Map<String, dynamic>? body,
    bool includeAuth = true,
  }) async {
    try {
      final response = await _client.patch(
        Uri.parse(endpoint),
        headers: _getHeaders(includeAuth: includeAuth),
        body: body != null ? json.encode(body) : null,
      );

      return _handleResponse(response);
    } catch (e) {
      throw NetworkException(message: 'Network error: ${e.toString()}');
    }
  }

  // DELETE request
  Future<dynamic> delete(
    String endpoint, {
    bool includeAuth = true,
  }) async {
    try {
      final response = await _client.delete(
        Uri.parse(endpoint),
        headers: _getHeaders(includeAuth: includeAuth),
      );

      return _handleResponse(response);
    } catch (e) {
      throw NetworkException(message: 'Network error: ${e.toString()}');
    }
  }

  // Handle response
  dynamic _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        if (response.body.isEmpty) return null;
        return json.decode(response.body);
      
      case 204:
        return null;
      
      case 400:
        throw ValidationException(
          message: 'Bad request',
          details: _tryDecodeError(response.body),
        );
      
      case 401:
        throw UnauthorizedException(
          message: 'Unauthorized',
          details: _tryDecodeError(response.body),
        );
      
      case 403:
        throw UnauthorizedException(
          message: 'Forbidden',
          details: _tryDecodeError(response.body),
        );
      
      case 404:
        throw NotFoundException(
          message: 'Not found',
          details: _tryDecodeError(response.body),
        );
      
      case 500:
      case 502:
      case 503:
        throw ServerException(
          message: 'Server error',
          details: _tryDecodeError(response.body),
        );
      
      default:
        throw AppException(
          message: 'Unexpected error occurred',
          code: response.statusCode.toString(),
          details: _tryDecodeError(response.body),
        );
    }
  }

  // Try to decode error message
  dynamic _tryDecodeError(String body) {
    try {
      final decoded = json.decode(body);
      return decoded['message'] ?? decoded['error'] ?? decoded;
    } catch (e) {
      return body;
    }
  }

  // Upload file (multipart)
  Future<dynamic> uploadFile(
    String endpoint,
    String filePath,
    String fieldName, {
    Map<String, String>? additionalFields,
  }) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(endpoint));
      
      // Add headers
      if (_authToken != null) {
        request.headers['Authorization'] = 'Bearer $_authToken';
      }

      // Add file
      request.files.add(await http.MultipartFile.fromPath(fieldName, filePath));

      // Add additional fields
      if (additionalFields != null) {
        request.fields.addAll(additionalFields);
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response);
    } catch (e) {
      throw NetworkException(message: 'File upload error: ${e.toString()}');
    }
  }

  // Dispose
  void dispose() {
    _client.close();
  }
}