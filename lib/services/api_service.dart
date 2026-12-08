/*
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:kissable_userapp/services/token_store.dart';

class ApiService {
  /// todo : user app
  // static const String baseUrl = 'https://morexaindustry.com/kissable/api/';
  // static const String baseUrl = 'https://kissablek9care.com/api/';

  /// todo : e-commerce App
  static const String baseUrl = 'https://kissablek9care.com/private/api/';
  static const Duration timeoutDuration = Duration(minutes: 1);

  // Headers
  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Headers with auth token
  static Map<String, String> _headersWithAuth(String? token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  // Helper method to get token when needed
  static String? _getToken() {
    try {
      final authController = Get.find<AuthController>();
      return authController.getToken();
    } catch (e) {
      debugPrint('Error getting token: $e');
      return null;
    }
  }

  // GET Request
  static Future<Map<String, dynamic>> get({
    required String endpoint,
    String? token,
    Map<String, String>? queryParams,
    bool isShow = false,
  }) async {
    try {
      // Use provided token or get from change_password
      final authToken = token ?? _getToken();

      String url = '$baseUrl$endpoint';
      debugPrint("url : $url");
      debugPrint("token : $authToken");

      if (queryParams != null && queryParams.isNotEmpty) {
        final uri = Uri.parse(url);
        final newUri = uri.replace(queryParameters: queryParams);
        url = newUri.toString();
      }

      final response = await http
          .get(
            Uri.parse(url),
            headers: authToken != null ? _headersWithAuth(authToken) : _headers,
          )
          .timeout(timeoutDuration);

      return _handleResponse(response, isShow: isShow);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST Request
  static Future<Map<String, dynamic>> post({
    required String endpoint,
    required Map<String, dynamic> body,
    String? token,
    bool isShow = false,
    bool showSuccess = false,
    bool useToken = true,
  }) async {
    try {
      // useToken: false → public API, skip auth header entirely
      final authToken = useToken ? (token ?? _getToken()) : null;
      log("token:: $authToken");
      log("url:: ${'$baseUrl$endpoint'}");
      final response = await http
          .post(
            Uri.parse('$baseUrl$endpoint'),
            headers: authToken != null ? _headersWithAuth(authToken) : _headers,
            body: jsonEncode(body),
          )
          .timeout(timeoutDuration);
      debugPrint("url===>${'$baseUrl$endpoint'}");
      return _handleResponse(response, isShow: isShow,showSuccess: showSuccess);
    } catch (e) {
      throw _handleError(e);
    }
  }

  static Future<Map<String, dynamic>> multipartPost({
    required String endpoint,
    required Map<String, String> fields,
    String? token,
  }) async {
    var uri = Uri.parse('$baseUrl$endpoint');
    token = _getToken();

    debugPrint("uri : $uri");

    var request = http.MultipartRequest('POST', uri);
    request.headers['Authorization'] =
        'Bearer $token'; // Replace with actual token
    request.fields.addAll(fields);

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      return jsonDecode(responseBody);
    } else {
      throw Exception('Failed with status: ${response.statusCode}');
    }
  }

  // PUT Request
  static Future<Map<String, dynamic>> put({
    required String endpoint,
    required Map<String, dynamic> body,
    String? token,
  }) async {
    try {
      // Use provided token or get from change_password
      final authToken = token ?? _getToken();

      final response = await http
          .put(
            Uri.parse('$baseUrl$endpoint'),
            headers: authToken != null ? _headersWithAuth(authToken) : _headers,
            body: jsonEncode(body),
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE Request
  static Future<Map<String, dynamic>> delete({
    required String endpoint,
    String? token,
  }) async {
    try {
      // Use provided token or get from change_password
      final authToken = token ?? _getToken();

      final response = await http
          .delete(
            Uri.parse('$baseUrl$endpoint'),
            headers: authToken != null ? _headersWithAuth(authToken) : _headers,
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PATCH Request
  static Future<Map<String, dynamic>> patch({
    required String endpoint,
    required Map<String, dynamic> body,
    String? token,
  }) async {
    try {
      // Use provided token or get from change_password
      final authToken = token ?? _getToken();

      final response = await http
          .patch(
            Uri.parse('$baseUrl$endpoint'),
            headers: authToken != null ? _headersWithAuth(authToken) : _headers,
            body: jsonEncode(body),
          )
          .timeout(timeoutDuration);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // File Upload
  static Future<Map<String, dynamic>> uploadFile({
    required String endpoint,
    required String filePath,
    required String fieldName,
    String? token,
    Map<String, String>? additionalFields,
  }) async {
    try {
      // Use provided token or get from change_password
      final authToken = token ?? _getToken();

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl$endpoint'),
      );

      // Add headers
      if (authToken != null) {
        request.headers['Authorization'] = 'Bearer $authToken';
      }

      // Add file
      request.files.add(await http.MultipartFile.fromPath(fieldName, filePath));

      // Add additional fields
      if (additionalFields != null) {
        request.fields.addAll(additionalFields);
      }

      final streamedResponse = await request.send().timeout(timeoutDuration);
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  static Map<String, dynamic> _handleResponse(
    http.Response response, {
    bool isShow = false,
        bool showSuccess = false,
  }) {
    final statusCode = response.statusCode;
    final responseBody = response.body;

    if (responseBody.trim().startsWith("<!DOCTYPE html>") ||
        responseBody.trim().startsWith("<html")) {
      throw ApiException(
        statusCode: statusCode,
        message:
            "Received HTML instead of JSON. Possibly blocked by bot verification.",
      );
    }

    if (statusCode >= 200 && statusCode < 300) {
      try {
        log("Response Body: $responseBody");

        final decodedResponse = jsonDecode(responseBody);

        if (decodedResponse is Map<String, dynamic> &&
            decodedResponse["message"] != null &&
            showSuccess) {
          _showGetXSnackbar(
            decodedResponse["message"],
            isError: false,
            isShow: isShow,
          );
        }

        if (decodedResponse is List) {
          return {"data": decodedResponse};
        }
        return decodedResponse;
      } catch (e) {
        debugPrint("JSON Decode Error: $e");
        debugPrint("Response: $responseBody");

        _showGetXSnackbar(responseBody, isError: true, isShow: isShow);
        return {'message': responseBody};
      }
    } else {
      String errorMessage = '';
      try {
        final decodedError = jsonDecode(responseBody);
        debugPrint("Decoded Error Response: $decodedError"); // Debug debugPrint

        // Check for message first, but only if it's not empty
        if (decodedError['message'] != null &&
            decodedError['message'].toString().trim().isNotEmpty) {
          errorMessage = decodedError['message'];
        }
        // Then check for error field
        else if (decodedError['error'] != null &&
            decodedError['error'].toString().trim().isNotEmpty) {
          errorMessage = decodedError['error'];
        }
        // Check for errors array (common in validation responses)
        else if (decodedError['errors'] != null) {
          if (decodedError['errors'] is Map) {
            // Handle validation errors object
            final errors = decodedError['errors'] as Map<String, dynamic>;
            final firstError = errors.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              errorMessage = firstError.first.toString();
            } else {
              errorMessage = firstError.toString();
            }
          } else if (decodedError['errors'] is List) {
            // Handle errors array
            final errorsList = decodedError['errors'] as List;
            errorMessage =
                errorsList.isNotEmpty ? errorsList.first.toString() : '';
          }
        }
        // Default fallback
        else {
          errorMessage = _getErrorMessage(statusCode, responseBody);
        }

        debugPrint("Final Error Message: $errorMessage");

        // If still empty after all checks, use default message
        if (errorMessage.trim().isEmpty) {
          errorMessage = _getErrorMessage(statusCode, responseBody);
        }
      } catch (e) {
        debugPrint("Error parsing JSON: $e");
        errorMessage = _getErrorMessage(statusCode, responseBody);
      }

      // Show the error message
      _showGetXSnackbar(errorMessage, isError: true, isShow: isShow);

      throw ApiException(statusCode: statusCode, message: errorMessage);
    }
  }

  static void _showGetXSnackbar(
    String message, {
    bool isError = false,
    bool isShow = false,
  }) {
    if (isShow == true) {
      Get.snackbar(
        isError ? "Error" : "Success",
        message,
        snackPosition: SnackPosition.TOP,
        backgroundColor:
            isError ? Colors.red.withOpacity(0.8) : Color(0xFFF45197),
        colorText: Colors.white,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(5),
        borderRadius: 8,
        isDismissible: true,
        dismissDirection: DismissDirection.horizontal,
      );
    }
  }

  // Error handler
  static ApiException _handleError(dynamic error) {
    if (error is SocketException) {
      return ApiException(statusCode: 0, message: 'No internet connection');
    } else if (error is HttpException) {
      return ApiException(statusCode: 0, message: 'HTTP error occurred');
    } else if (error is ApiException) {
      return error;
    } else {
      return ApiException(
        statusCode: 0,
        message: 'An unexpected error occurred: ${error.toString()}',
      );
    }
  }

  // Get error message based on status code
  static String _getErrorMessage(int statusCode, String responseBody) {
    try {
      final decoded = jsonDecode(responseBody);
      if (decoded['message'] != null) {
        return decoded['message'];
      }
    } catch (e) {
      // If JSON decode fails, use default messages
    }

    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthorized access';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Resource not found';
      case 500:
        return 'Internal server error';
      case 502:
        return 'Bad gateway';
      case 503:
        return 'Service unavailable';
      case 422:
        return 'Unprocessable Entity';
      default:
        return 'Something went wrong.';
    }
  }
}

// Custom Exception Class
class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({required this.statusCode, required this.message});

  @override
  String toString() => message;
}
*/


import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:kissable_userapp/services/api_message_string_file.dart';
import 'package:kissable_userapp/services/token_store.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

class ApiService {
  /// todo : user app
  // static const String baseUrl = 'https://morexaindustry.com/kissable/api/';
  // static const String baseUrl = 'https://kissablek9care.com/api/';

  /// todo : e-commerce App
  static const String baseUrl = 'https://kissablek9care.com/private/api/'; /// app live url use
  // static const String baseUrl = 'http://192.168.1.12:8021/api/';
  static const Duration timeoutDuration = Duration(minutes: 1);

  // ─── Headers ──────────────────────────────────────────────────────────────

  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'User-Agent': 'Mozilla/5.0 (compatible; FlutterApp/1.0)',
  };

  static Map<String, String> _headersWithAuth(String? token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'User-Agent': 'Mozilla/5.0 (compatible; FlutterApp/1.0)',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  // ─── Token Helper ─────────────────────────────────────────────────────────

  static String? _getToken() {
    try {
      final authController = Get.find<AuthController>();
      return authController.getToken();
    } catch (e) {
      debugPrint('Error getting token: $e');
      return null;
    }
  }

  // ─── GET ──────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> get({
    required String endpoint,
    String? token,
    Map<String, String>? queryParams,
    bool isShow = false,
  }) async {
    try {
      final authToken = token ?? _getToken();

      String url = '$baseUrl$endpoint';
      debugPrint("GET url  : $url");
      debugPrint("GET token: $authToken");

      if (queryParams != null && queryParams.isNotEmpty) {
        final uri = Uri.parse(url);
        url = uri.replace(queryParameters: queryParams).toString();
      }

      final response = await http
          .get(
        Uri.parse(url),
        headers:
        authToken != null ? _headersWithAuth(authToken) : _headers,
      )
          .timeout(timeoutDuration);

      return _handleResponse(response, isShow: isShow);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ─── POST ─────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> post({
    required String endpoint,
    required Map<String, dynamic> body,
    String? token,
    bool isShow = false,
    bool showSuccess = false,
    bool useToken = true,
  }) async {
    try {
      final authToken = useToken ? (token ?? _getToken()) : null;
      log("POST token: $authToken");
      log("POST url  : ${'$baseUrl$endpoint'}");

      final response = await http
          .post(
        Uri.parse('$baseUrl$endpoint'),
        headers:
        authToken != null ? _headersWithAuth(authToken) : _headers,
        body: jsonEncode(body),
      )
          .timeout(timeoutDuration);

      debugPrint("POST url ===> ${'$baseUrl$endpoint'}");
      return _handleResponse(response, isShow: isShow, showSuccess: showSuccess);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Multipart POST ───────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> multipartPost({
    required String endpoint,
    required Map<String, String> fields,
    String? token,
  }) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final authToken = token ?? _getToken();

    debugPrint("MULTIPART uri: $uri");

    final request = http.MultipartRequest('POST', uri);

    if (authToken != null) {
      request.headers['Authorization'] = 'Bearer $authToken';
    }
    request.headers['User-Agent'] = 'Mozilla/5.0 (compatible; FlutterApp/1.0)';
    request.fields.addAll(fields);

    final streamedResponse = await request.send().timeout(timeoutDuration);
    final responseBody = await streamedResponse.stream.bytesToString();

    if (streamedResponse.statusCode >= 200 &&
        streamedResponse.statusCode < 300) {
      return jsonDecode(responseBody);
    } else {
      throw ApiException(
        statusCode: streamedResponse.statusCode,
        message: _getErrorMessage(streamedResponse.statusCode, responseBody),
      );
    }
  }

  // ─── PUT ──────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> put({
    required String endpoint,
    required Map<String, dynamic> body,
    String? token,
    bool isShow = false,
  }) async {
    try {
      final authToken = token ?? _getToken();

      final response = await http
          .put(
        Uri.parse('$baseUrl$endpoint'),
        headers:
        authToken != null ? _headersWithAuth(authToken) : _headers,
        body: jsonEncode(body),
      )
          .timeout(timeoutDuration);

      return _handleResponse(response, isShow: isShow);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ─── DELETE ───────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> delete({
    required String endpoint,
    String? token,
    bool isShow = false,
  }) async {
    try {
      final authToken = token ?? _getToken();

      final response = await http
          .delete(
        Uri.parse('$baseUrl$endpoint'),
        headers:
        authToken != null ? _headersWithAuth(authToken) : _headers,
      )
          .timeout(timeoutDuration);

      return _handleResponse(response, isShow: isShow);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ─── PATCH ────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> patch({
    required String endpoint,
    required Map<String, dynamic> body,
    String? token,
    bool isShow = false,
  }) async {
    try {
      final authToken = token ?? _getToken();

      final response = await http
          .patch(
        Uri.parse('$baseUrl$endpoint'),
        headers:
        authToken != null ? _headersWithAuth(authToken) : _headers,
        body: jsonEncode(body),
      )
          .timeout(timeoutDuration);

      return _handleResponse(response, isShow: isShow);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ─── File Upload ──────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> uploadFile({
    required String endpoint,
    required String filePath,
    required String fieldName,
    String? token,
    Map<String, String>? additionalFields,
    bool isShow = false,
  }) async {
    try {
      final authToken = token ?? _getToken();

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl$endpoint'),
      );

      if (authToken != null) {
        request.headers['Authorization'] = 'Bearer $authToken';
      }
      request.headers['User-Agent'] =
      'Mozilla/5.0 (compatible; FlutterApp/1.0)';

      request.files.add(await http.MultipartFile.fromPath(fieldName, filePath));

      if (additionalFields != null) {
        request.fields.addAll(additionalFields);
      }

      final streamedResponse = await request.send().timeout(timeoutDuration);
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response, isShow: isShow);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ─── Response Handler ─────────────────────────────────────────────────────

  static Map<String, dynamic> _handleResponse(
      http.Response response, {
        bool isShow = false,
        bool showSuccess = false,
      }) {
    final statusCode = response.statusCode;
    final responseBody = response.body;

    // ── Detect HTML response (bot-protect / WAF redirect) ──
    final trimmed = responseBody.trim().toLowerCase();
    if (trimmed.startsWith("<!doctype html") || trimmed.startsWith("<html")) {
      String htmlErrorMsg;
      switch (statusCode) {
        case 200:
          htmlErrorMsg =
          "Server returned an unexpected page instead of data. "
              "The API may be blocked by bot protection or server misconfiguration.";
          break;
        case 403:
          htmlErrorMsg =
          "Access forbidden — the server is blocking this request.";
          break;
        case 503:
          htmlErrorMsg = "Service temporarily unavailable. Please try again later.";
          break;
        default:
          htmlErrorMsg =
          "Received an unexpected HTML response from the server.";
      }

      showGetXSnackbar(htmlErrorMsg, isError: true, isShow: isShow);
      throw ApiException(statusCode: statusCode, message: htmlErrorMsg);
    }

    // ── Success (2xx) ──
    if (statusCode >= 200 && statusCode < 300) {
      try {
        log("Response Body: $responseBody");
        final decoded = jsonDecode(responseBody);

        if (decoded is Map<String, dynamic> &&
            decoded["message"] != null &&
            showSuccess) {
          showGetXSnackbar(
            decoded["message"].toString(),
            isError: false,
            isShow: isShow,
          );
        }

        if (decoded is List) return {"data": decoded};
        return decoded as Map<String, dynamic>;
      } catch (e) {
        debugPrint("JSON Decode Error: $e");
        debugPrint("Response: $responseBody");
        showGetXSnackbar(responseBody, isError: true, isShow: isShow);
        return {'message': responseBody};
      }
    }

    // ── Error (4xx / 5xx) ──
    String errorMessage = '';
    try {
      final decodedError = jsonDecode(responseBody) as Map<String, dynamic>;
      debugPrint("Decoded Error Response: $decodedError");

      if (_notEmpty(decodedError['message'])) {
        errorMessage = decodedError['message'].toString().trim();
      } else if (_notEmpty(decodedError['error'])) {
        errorMessage = decodedError['error'].toString().trim();
      } else if (decodedError['errors'] != null) {
        final errors = decodedError['errors'];
        if (errors is Map<String, dynamic>) {
          final firstVal = errors.values.first;
          errorMessage = firstVal is List && firstVal.isNotEmpty
              ? firstVal.first.toString()
              : firstVal.toString();
        } else if (errors is List && errors.isNotEmpty) {
          errorMessage = errors.first.toString();
        }
      }
    } catch (e) {
      debugPrint("Error parsing error JSON: $e");
    }

    if (errorMessage.trim().isEmpty) {
      errorMessage = _getErrorMessage(statusCode, responseBody);
    }

    debugPrint("Final Error Message: $errorMessage");
    showGetXSnackbar(errorMessage, isError: true, isShow: isShow);
    throw ApiException(statusCode: statusCode, message: errorMessage);
  }

  // ─── Snackbar ─────────────────────────────────────────────────────────────



  static void showGetXSnackbar(
      String message, {
        bool isError = false,
        bool isShow = false,
      }) {
    if (!isShow) return;
    Get.snackbar(
      isError ? S.current.error : S.current.success,
      ApiMessageStringFile.getApiErrorMessage(message),
      // message,
      snackPosition: SnackPosition.TOP,
      backgroundColor:
      isError ? Colors.red.withOpacity(0.8) : const Color(0xFFF45197),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(5),
      borderRadius: 8,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
    );
  }

  // ─── Error Handler ────────────────────────────────────────────────────────

  static ApiException _handleError(dynamic error) {
    if (error is ApiException) return error;

    if (error is SocketException) {
      return ApiException(
          statusCode: 0,
          message:
          'No internet connection. Please check your network and try again.');
    }
    if (error is HttpException) {
      return ApiException(statusCode: 0, message: 'HTTP error occurred.');
    }
    if (error.runtimeType.toString().contains('TimeoutException')) {
      return ApiException(
          statusCode: 0,
          message: 'Request timed out. Please try again.');
    }

    return ApiException(
      statusCode: 0,
      message: 'An unexpected error occurred: ${error.toString()}',
    );
  }

  // ─── Status Code → Message ────────────────────────────────────────────────

  static String _getErrorMessage(int statusCode, String responseBody) {
    try {
      final decoded = jsonDecode(responseBody);
      if (decoded is Map && _notEmpty(decoded['message'])) {
        return decoded['message'].toString().trim();
      }
    } catch (_) {}

    switch (statusCode) {
      case 400:
        return 'Bad request. Please check your input.';
      case 401:
        return 'Unauthorized. Please log in again.';
      case 403:
        return 'Access forbidden. You do not have permission.';
      case 404:
        return 'Resource not found.';
      case 408:
        return 'Request timed out. Please try again.';
      case 409:
        return 'Conflict. The resource already exists.';
      case 422:
        return 'Validation failed. Please check your input.';
      case 429:
        return 'Too many requests. Please slow down.';
      case 500:
        return 'Internal server error. Please try again later.';
      case 502:
        return 'Bad gateway. Server is unreachable.';
      case 503:
        return 'Service unavailable. Please try again later.';
      case 504:
        return 'Gateway timeout. Please try again.';
      default:
        return 'Something went wrong (status $statusCode).';
    }
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  static bool _notEmpty(dynamic value) =>
      value != null && value.toString().trim().isNotEmpty;
}

// ─── Custom Exception ──────────────────────────────────────────────────────

class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException({required this.statusCode, required this.message});

  @override
  String toString() => message;
}