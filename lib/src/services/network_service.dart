import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:time_tracker/src/constants/api_constants.dart';
import 'package:time_tracker/src/utils/error_utils.dart';
import 'package:time_tracker/src/utils/logger.dart';

/// Network service for HTTP requests
class NetworkService {
  static final NetworkService _instance = NetworkService._internal();
  factory NetworkService() => _instance;
  NetworkService._internal();

  final Map<String, String> _defaultHeaders = {
    ApiConstants.contentTypeHeader: ApiConstants.jsonContentType,
    ApiConstants.acceptHeader: ApiConstants.jsonContentType,
    ApiConstants.userAgentHeader: ApiConstants.userAgent,
  };

  /// Make GET request
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParams,
    Duration? timeout,
  }) async {
    return await _makeRequest(
      'GET',
      endpoint,
      headers: headers,
      queryParams: queryParams,
      timeout: timeout,
    );
  }

  /// Make POST request
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Duration? timeout,
  }) async {
    return await _makeRequest(
      'POST',
      endpoint,
      headers: headers,
      body: body,
      timeout: timeout,
    );
  }

  /// Make PUT request
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Duration? timeout,
  }) async {
    return await _makeRequest(
      'PUT',
      endpoint,
      headers: headers,
      body: body,
      timeout: timeout,
    );
  }

  /// Make DELETE request
  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    return await _makeRequest(
      'DELETE',
      endpoint,
      headers: headers,
      timeout: timeout,
    );
  }

  /// Make PATCH request
  Future<Map<String, dynamic>> patch(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Duration? timeout,
  }) async {
    return await _makeRequest(
      'PATCH',
      endpoint,
      headers: headers,
      body: body,
      timeout: timeout,
    );
  }

  /// Upload file
  Future<Map<String, dynamic>> uploadFile(
    String endpoint,
    File file, {
    Map<String, String>? headers,
    Map<String, String>? fields,
    Duration? timeout,
  }) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse('${ApiConstants.currentBaseUrl}$endpoint'));
      
      // Add headers
      request.headers.addAll(_defaultHeaders);
      if (headers != null) {
        request.headers.addAll(headers);
      }
      
      // Add fields
      if (fields != null) {
        request.fields.addAll(fields);
      }
      
      // Add file
      final fileBytes = await file.readAsBytes();
      final multipartFile = http.MultipartFile.fromBytes(
        'file',
        fileBytes,
        filename: file.path.split('/').last,
      );
      request.files.add(multipartFile);
      
      // Send request
      final streamedResponse = await request.send().timeout(
        timeout ?? ApiConstants.sendTimeout,
      );
      
      final response = await http.Response.fromStream(streamedResponse);
      
      Logger.networkRequest('UPLOAD', endpoint, statusCode: response.statusCode);
      
      return _handleResponse(response);
    } catch (e) {
      Logger.error('File upload failed', error: e, tag: 'NETWORK');
      throw NetworkException('File upload failed: $e');
    }
  }

  /// Make HTTP request
  Future<Map<String, dynamic>> _makeRequest(
    String method,
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    Duration? timeout,
  }) async {
    try {
      final uri = _buildUri(endpoint, queryParams);
      final finalHeaders = {..._defaultHeaders, ...?headers};
      
      late http.Response response;
      
      switch (method.toUpperCase()) {
        case 'GET':
          response = await http.get(uri, headers: finalHeaders).timeout(
            timeout ?? ApiConstants.receiveTimeout,
          );
          break;
        case 'POST':
          response = await http.post(
            uri,
            headers: finalHeaders,
            body: body != null ? json.encode(body) : null,
          ).timeout(timeout ?? ApiConstants.sendTimeout);
          break;
        case 'PUT':
          response = await http.put(
            uri,
            headers: finalHeaders,
            body: body != null ? json.encode(body) : null,
          ).timeout(timeout ?? ApiConstants.sendTimeout);
          break;
        case 'DELETE':
          response = await http.delete(uri, headers: finalHeaders).timeout(
            timeout ?? ApiConstants.sendTimeout,
          );
          break;
        case 'PATCH':
          response = await http.patch(
            uri,
            headers: finalHeaders,
            body: body != null ? json.encode(body) : null,
          ).timeout(timeout ?? ApiConstants.sendTimeout);
          break;
        default:
          throw ArgumentError('Unsupported HTTP method: $method');
      }
      
      Logger.networkRequest(method, endpoint, statusCode: response.statusCode);
      
      return _handleResponse(response);
    } catch (e) {
      Logger.error('Network request failed', error: e, tag: 'NETWORK');
      throw NetworkException('Network request failed: $e');
    }
  }

  /// Build URI with query parameters
  Uri _buildUri(String endpoint, Map<String, dynamic>? queryParams) {
    final baseUrl = ApiConstants.currentBaseUrl;
    var uri = Uri.parse('$baseUrl$endpoint');
    
    if (queryParams != null && queryParams.isNotEmpty) {
      uri = uri.replace(queryParameters: {
        ...uri.queryParameters,
        ...queryParams.map((key, value) => MapEntry(key, value.toString())),
      });
    }
    
    return uri;
  }

  /// Handle HTTP response
  Map<String, dynamic> _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case ApiConstants.successCode:
      case ApiConstants.createdCode:
        if (response.body.isEmpty) {
          return {};
        }
        return json.decode(response.body) as Map<String, dynamic>;
      
      case ApiConstants.noContentCode:
        return {};
      
      case ApiConstants.badRequestCode:
        throw ValidationException('Bad request: ${response.body}');
      
      case ApiConstants.unauthorizedCode:
        throw AuthException('Unauthorized: ${response.body}');
      
      case ApiConstants.forbiddenCode:
        throw AppException('Forbidden: ${response.body}');
      
      case ApiConstants.notFoundCode:
        throw AppException('Not found: ${response.body}');
      
      case ApiConstants.conflictCode:
        throw AppException('Conflict: ${response.body}');
      
      case ApiConstants.unprocessableEntityCode:
        throw ValidationException('Unprocessable entity: ${response.body}');
      
      case ApiConstants.tooManyRequestsCode:
        throw AppException('Too many requests: ${response.body}');
      
      case ApiConstants.internalServerErrorCode:
      case ApiConstants.serviceUnavailableCode:
        throw NetworkException('Server error: ${response.body}');
      
      default:
        throw NetworkException('Unexpected status code: ${response.statusCode}');
    }
  }

  /// Check network connectivity
  Future<bool> isConnected() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Set authentication header
  void setAuthToken(String token) {
    _defaultHeaders[ApiConstants.authorizationHeader] = 'Bearer $token';
  }

  /// Clear authentication header
  void clearAuthToken() {
    _defaultHeaders.remove(ApiConstants.authorizationHeader);
  }
}

import 'dart:io';
