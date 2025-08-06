import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:floward_task/core/exceptions/app_exception.dart';
import 'package:flutter/foundation.dart';

class NetworkUtils {
  static final String _baseUrl = "https://api.openweathermap.org/data/2.5/";
  static final String _apiKey = 'b5c3a5651907728a9caa85e9252c1354';

  static late Dio _dio;

  static Future<void> init() async {
    _dio = Dio()..options.baseUrl = _baseUrl;
    _dio.options.queryParameters.addAll({'appid': _apiKey});
    _dio.options.validateStatus = (status) => status! < 300;
  }

  static Future<Either<Response<dynamic>, AppException>> get(
    String path, {
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      _setHeaders(headers: headers);
      final response = await _dio.get(path, queryParameters: queryParams);
      _logResponse(response);
      return Left(response);
    } on DioException catch (e) {
      return Right(mapDioException(e));
    }
  }

  static Future<Either<Response<dynamic>, AppException>> post(
    String path, {
    Map<String, dynamic>? data,
    FormData? formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      _setHeaders(headers: headers);
      final response = await _dio.post(path, data: formData ?? data);
      _logResponse(response);
      return Left(response);
    } on DioException catch (e) {
      return Right(mapDioException(e));
    }
  }

  static Future<Either<Response<dynamic>, AppException>> patch(
    String path, {
    Map<String, dynamic>? data,
    FormData? formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      _setHeaders(headers: headers);
      final response = await _dio.patch(path, data: formData ?? data);
      _logResponse(response);
      return Left(response);
    } on DioException catch (e) {
      return Right(mapDioException(e));
    }
  }

  static Future<Either<Response<dynamic>, AppException>> delete(
    String path, {
    Map<String, dynamic>? data,
    FormData? formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      _setHeaders(headers: headers);
      final response = await _dio.delete(path, data: formData ?? data);
      _logResponse(response);
      return Left(response);
    } on DioException catch (e) {
      return Right(mapDioException(e));
    }
  }

  static void _setHeaders({required Map<String, dynamic>? headers}) {
    _dio.options.headers = {"Accept": "application/json"};
    if (headers != null) {
      _dio.options.headers.addAll(headers);
    }
  }

  static void _logResponse(Response response) {
    final statusCode = response.statusCode;
    if (!kDebugMode) {
      return;
    }
    _log('=' * 100);
    _log(
      '🌐 Path: [${response.requestOptions.method}] ${response.requestOptions.baseUrl + response.requestOptions.path}',
    );
    _log('-' * 100);
    _log('📋 Headers: ${response.requestOptions.headers}');
    _log('-' * 100);
    _log('🛠️ Query Params: ${response.requestOptions.queryParameters}');
    _log('-' * 100);
    _logFormData(response.requestOptions.data);
    _log('-' * 100);
    _log('🛑 Status Code: $statusCode');
    _log('✅ Response: ${jsonEncode(response.data)}');
    _log('=' * 100);
  }

  static void _logFormData(dynamic data) {
    if (data.runtimeType != FormData) {
      _log('📝 Body: $data');
      return;
    }
    StringBuffer buffer = StringBuffer();

    data.fields.forEach((field) {
      buffer.write(', Field: ${field.key}: ${field.value}');
    });

    data.files.forEach((file) {
      buffer.write(
        ', File: ${file.key}: ${file.value.filename}, ${file.value.length} bytes',
      );
    });
    _log('📝 FormData: $buffer'.replaceFirst(', ', ''));
  }

  static void _log(String text) {
    final pattern = RegExp('.{1,800}');
    pattern.allMatches(text).forEach((match) => debugPrint(match.group(0)));
  }
}
