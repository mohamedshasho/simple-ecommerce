import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../environment.dart';
import '../shared_model/result.dart';

final class ApiService {
  ApiService({
    String? baseUrl,
    http.Client? client,
  }) : _baseUrl = baseUrl ?? Environment.baseUrl,
       _client = client ?? http.Client();

  final String _baseUrl;
  final http.Client _client;

  Map<String, String> get _headers => {
    HttpHeaders.contentTypeHeader: 'application/json; charset=utf-8',
    HttpHeaders.acceptHeader: 'application/json',
  };

  Future<Result<T>> get<T>({
    required String endpoint,
    required T Function(Object? json) fromJson,
    Map<String, String>? queryParams,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint').replace(
        queryParameters: queryParams,
      );
      final response = await _client.get(uri, headers: _headers);
      return _handleResponse(response, fromJson);
    } on SocketException {
      return Result.failure(message: 'No internet connection', code: 0);
    } on HttpException {
      return Result.failure(message: 'Server error', code: 500);
    } catch (e) {
      return Result.failure(message: e.toString(), code: 0);
    }
  }

  Future<Result<T>> post<T>({
    required String endpoint,
    required T Function(Object? json) fromJson,
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      final response = await _client.post(
        uri,
        headers: _headers,
        body: jsonEncode(body),
      );
      return _handleResponse(response, fromJson);
    } on SocketException {
      return Result.failure(message: 'No internet connection', code: 0);
    } on HttpException {
      return Result.failure(message: 'Server error', code: 500);
    } catch (e) {
      return Result.failure(message: e.toString(), code: 0);
    }
  }

  Future<Result<T>> put<T>({
    required String endpoint,
    required T Function(Object? json) fromJson,
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      final response = await _client.put(
        uri,
        headers: _headers,
        body: jsonEncode(body),
      );
      return _handleResponse(response, fromJson);
    } on SocketException {
      return Result.failure(message: 'No internet connection', code: 0);
    } on HttpException {
      return Result.failure(message: 'Server error', code: 500);
    } catch (e) {
      return Result.failure(message: e.toString(), code: 0);
    }
  }

  Future<Result<T>> delete<T>({
    required String endpoint,
    required T Function(Object? json) fromJson,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      final response = await _client.delete(uri, headers: _headers);
      return _handleResponse(response, fromJson);
    } on SocketException {
      return Result.failure(message: 'No internet connection', code: 0);
    } on HttpException {
      return Result.failure(message: 'Server error', code: 500);
    } catch (e) {
      return Result.failure(message: e.toString(), code: 0);
    }
  }

  Result<T> _handleResponse<T>(
    http.Response response,
    T Function(Object? json) fromJson,
  ) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final decoded = jsonDecode(response.body);
      return Result.success(fromJson(decoded));
    }
    return Result.failure(
      message: 'Request failed with status ${response.statusCode}',
      code: response.statusCode,
    );
  }

  void dispose() => _client.close();
}
