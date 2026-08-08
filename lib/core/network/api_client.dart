import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

import 'api_config.dart';

class ApiException implements Exception {
  final int? statusCode;
  final String message;
  final dynamic error;

  ApiException(this.message, {this.statusCode, this.error});

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class ApiClient {
  final http.Client _client;
  final bool debug;

  ApiClient({http.Client? client, this.debug = true}) : _client = client ?? http.Client();

  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) {
    return _request(method: 'GET', path: path, query: queryParameters);
  }

  Future<dynamic> post(String path, {Map<String, dynamic>? body, Map<String, dynamic>? queryParameters}) {
    return _request(method: 'POST', path: path, body: body, query: queryParameters);
  }

  Future<dynamic> put(String path, {Map<String, dynamic>? body, Map<String, dynamic>? queryParameters}) {
    return _request(method: 'PUT', path: path, body: body, query: queryParameters);
  }

  Future<dynamic> patch(String path, {Map<String, dynamic>? body, Map<String, dynamic>? queryParameters}) {
    return _request(method: 'PATCH', path: path, body: body, query: queryParameters);
  }

  Future<dynamic> delete(String path, {Map<String, dynamic>? body, Map<String, dynamic>? queryParameters}) {
    return _request(method: 'DELETE', path: path, body: body, query: queryParameters);
  }

  WebSocketChannel connectWebSocket(String path) {
    final httpUri = _buildUri(path);
    final wsUri = httpUri.replace(scheme: httpUri.scheme == 'https' ? 'wss' : 'ws');
    return WebSocketChannel.connect(wsUri);
  }

  Uri _buildUri(String path, {Map<String, dynamic>? query}) {
    var base = ApiConfig.baseUrl;
    if (!base.endsWith('/')) base += '/';
    final baseUri = Uri.parse(base);

    final normalizedPath = path.startsWith('/') ? path.substring(1) : path;

    final formattedQuery = <String, String>{
      if (query != null)
        for (final entry in query.entries)
          if (entry.value != null) entry.key: '${entry.value}',
    };

    return baseUri
        .resolve(normalizedPath)
        .replace(queryParameters: formattedQuery.isEmpty ? null : formattedQuery);
  }

  Future<http.Response> _send(String method, Uri uri, Map<String, dynamic>? body) {
    final encodedBody = body != null ? jsonEncode(body) : null;
    const headers = {'Content-Type': 'application/json'};

    switch (method) {
      case 'GET':
        return _client.get(uri);
      case 'POST':
        return _client.post(uri, headers: headers, body: encodedBody);
      case 'PUT':
        return _client.put(uri, headers: headers, body: encodedBody);
      case 'PATCH':
        return _client.patch(uri, headers: headers, body: encodedBody);
      case 'DELETE':
        return _client.delete(uri, headers: headers, body: encodedBody);
      default:
        throw ArgumentError('Unsupported method: $method');
    }
  }

  Future<dynamic> _request({
    required String method,
    required String path,
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
  }) async {
    final uri = _buildUri(path, query: query);

    if (debug) {
      log('==== REQUEST ====\n$method $uri\nBODY: ${body ?? '-'}', name: 'ApiClient');
    }

    try {
      final response = await _send(method, uri, body);

      if (debug) {
        log(
          '==== RESPONSE ====\n$method $uri\n${response.statusCode}: ${response.body}',
          name: 'ApiClient',
        );
      }

      final decoded = response.body.isEmpty ? null : jsonDecode(response.body);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException(
          _errorMessage(decoded) ?? response.body,
          statusCode: response.statusCode,
          error: decoded,
        );
      }

      return decoded;
    } on ApiException {
      rethrow;
    } catch (e) {
      if (debug) log('==== ERROR ====\n$method $uri\n$e', name: 'ApiClient');
      throw ApiException(e.toString());
    }
  }

  String? _errorMessage(dynamic decoded) {
    if (decoded is Map<String, dynamic>) {
      final message = decoded['message'] ?? decoded['detail'] ?? decoded['error'];
      if (message is String) return message;
    }
    return null;
  }
}
