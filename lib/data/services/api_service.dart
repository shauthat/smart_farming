import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  const ApiService();

  Future<dynamic> get(
    String url,
    String? token, {
    bool rawResponse = false,
  }) async {
    if (kDebugMode) {
      print('GET: $url');
    }

    final dio = Dio();
    try {
      final Response response = await dio.get(
        url,
        options: Options(
          headers: _getHeaders(url, token),
        ),
      );

      if (rawResponse) {
        return response;
      }

      return response.data;
    } catch (e) {
      rethrow;
    } finally {
      dio.close();
    }
  }

  Future<dynamic> post(
    String url,
    String? token, {
    dynamic data,
    bool rawResponse = false,
  }) async {
    if (kDebugMode) {
      print('POST: $url');
    }

    final dio = Dio();
    try {
      final Response response = await dio.post(
        url,
        data: data,
        options: Options(
          headers: _getHeaders(
            url,
            token,
          ),
        ),
      );

      if (rawResponse) {
        return response;
      }

      return response.data;
    } catch (e) {
      rethrow;
    } finally {
      dio.close();
    }
  }

  Future<dynamic> put(
    String url,
    String? token, {
    dynamic data,
    bool rawResponse = false,
  }) async {
    if (kDebugMode) {
      print('PUT: $url');
    }

    final dio = Dio();
    try {
      final Response response = await dio.put(
        url,
        data: data,
        options: Options(
          headers: _getHeaders(
            url,
            token,
          ),
        ),
      );

      if (rawResponse) {
        return response;
      }

      return response.data;
    } catch (e) {
      rethrow;
    } finally {
      dio.close();
    }
  }

  Future<dynamic> delete(
    String url,
    String? token, {
    dynamic data,
    bool rawResponse = false,
  }) async {
    if (kDebugMode) {
      print('Delete: $url');
    }

    final dio = Dio();
    try {
      final Response response = await dio.delete(
        url,
        data: data,
        options: Options(
          headers: _getHeaders(
            url,
            token,
          ),
        ),
      );

      if (rawResponse) {
        return response;
      }

      return response.data;
    } catch (e) {
      rethrow;
    } finally {
      dio.close();
    }
  }
}

Map<String, String> _getHeaders(String url, String? token) {
  final headers = <String, String>{
    'Content-Type': 'application/json; charset=utf-8',
    'Accept': 'application/json',
  };

  if ((token ?? '').isNotEmpty) {
    headers['Authorization'] = 'Bearer $token';
  }

  return headers;
}
