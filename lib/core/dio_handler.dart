import 'dart:io';
import 'package:cubit_test/core/app_constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHandler {
  late final Dio dio;

  DioHandler() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: AppConstants.connectTimeout),
        receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
      ),
    );

    // Add logger only in debug mode
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          compact: true,
          error: true,
        ),
      );
    }

    // Global error handler
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          handler.next(_dioException(e));
        },
      ),
    );
  }

  // -------------------- Error Handling --------------------
  DioException _dioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return DioException(
            requestOptions: error.requestOptions,
            error: 'Connection timed out. Please try again.');

      case DioExceptionType.sendTimeout:
        return DioException(
            requestOptions: error.requestOptions,
            error: 'Request took too long. Try again.');

      case DioExceptionType.receiveTimeout:
        return DioException(
            requestOptions: error.requestOptions,
            message: "Server took too long to respond.");

      case DioExceptionType.badResponse:
        return _handleServerError(error);

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return DioException(
              requestOptions: error.requestOptions,
              message: "No internet connection.");
        }
        if (error.error is FormatException) {
          return DioException(
              requestOptions: error.requestOptions,
              message: "Response format is not valid.");
        }
        return DioException(
            requestOptions: error.requestOptions,
            message: "Unexpected error occurred.");

      default:
        return DioException(
            requestOptions: error.requestOptions,
            message: "Something went wrong.");
    }
  }

  DioException _handleServerError(DioException error) {
    final statusCode = error.response?.statusCode ?? 0;
    final data = error.response?.data;

    String message = "Server error";

    if (statusCode >= 500) {
      message = "Server error, please try later.";
    } else if (statusCode >= 400) {
      message = data?["message"] ?? "Invalid request.";
    }

    return DioException(
      requestOptions: error.requestOptions,
      response: error.response,
      message: message,
      type: DioExceptionType.badResponse,
    );
  }
}