import 'dart:convert';

import 'package:api_integration/constants/api_constants.dart';
import 'package:api_integration/service/api_exception.dart';
import 'package:http/http.dart' as http;

enum HttpMethod { get, post, put, patch, delete }

class ApiService {
  final http.Client _client = http.Client();

  Uri _uri(String endpoint) => Uri.parse('${ApiConstants.baseUrl}$endpoint');

  Map<String, String> _headers(String? token) => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $token',
  };

  // Request Method
  Future<T> _request<T>(
    HttpMethod method,
    String endpoint, {
    dynamic body,
    String? token,
    required T Function(dynamic json) fromJson,
  }) async {
    final uri = _uri(endpoint);
    final header = _headers(token);
    late http.Response response;

    switch (method) {
      case HttpMethod.get:
        response = await _client.get(uri, headers: header);
        break;

      case HttpMethod.post:
        response = await _client.post(
          uri,
          headers: header,
          body: JsonEncoder(body),
        );
        break;
      case HttpMethod.put:
        response = await _client.put(
          uri,
          headers: header,
          body: jsonEncode(body),
        );
        break;
      case HttpMethod.patch:
        response = await _client.patch(
          uri,
          headers: header,
          body: jsonEncode(body),
        );
        break;
      case HttpMethod.delete:
        response = await _client.delete(uri, headers: header);
        break;
    }
    return _handleResponse(response, fromJson);
  }

  // Public method
  Future<T> get<T>(
    String endpoint, {
    String? token,
    required T Function(dynamic json) fromJson,
  }) => _request(HttpMethod.get, endpoint, token: token, fromJson: fromJson);

  Future<T> post<T>(
    String endpoint, {
    required dynamic body,
    String? token,
    required T Function(dynamic json) fromJson,
  }) => _request(
    HttpMethod.post,
    endpoint,
    body: body,
    token: token,
    fromJson: fromJson,
  );

  Future<T> put<T>(
    String endpoint, {
    required dynamic body,
    String? token,
    required T Function(dynamic json) fromJson,
  }) => _request(
    HttpMethod.put,
    endpoint,
    body: body,
    token: token,
    fromJson: fromJson,
  );

  Future<T> patch<T>(
    String endpoint, {
    required dynamic body,
    String? token,
    required T Function(dynamic json) fromJson,
  }) => _request(
    HttpMethod.patch,
    endpoint,
    body: body,
    token: token,
    fromJson: fromJson,
  );

  Future<T> delete<T>(
    String endpoint, {
    String? token,
    required T Function(dynamic json) fromJson,
  }) => _request(HttpMethod.delete, endpoint, token: token, fromJson: fromJson);

  // Response Handel

  T _handleResponse<T>(
    http.Response response,
    T Function(dynamic json) fromJson,
  ) {
    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return fromJson(decoded);
    } else {
      throw ApiException(decoded['message'], statusCode: response.statusCode);
    }
  }
}
