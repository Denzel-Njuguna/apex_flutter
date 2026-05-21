import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:apex_flutter/constants/userdefinedtypes.dart';
import 'package:apex_flutter/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_token_manager/flutter_secure_token_manager.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_token_manager/token.dart';

class LoginService {
  final ApiService _apiService = ApiService();

  Future<ApiResponse<TenantLoginResponse>> login(
    Logindata user,
    BuildContext context,
  ) async {
    try {
      // Validate input
      if (user.email.isEmpty || user.password.isEmpty) {
        return ApiError('Email and password are required');
      }

      final requestBody = {'email': user.email, 'password': user.password};

      print('Request body: $requestBody'); // Debug log

      // Make request using Dio (not http.Client)
      final response = await _apiService.dio.post(
        '/auth/login/tenant',
        data: requestBody, // Dio will automatically encode to JSON
      );

      // Check if widget is still mounted before showing UI
      if (!context.mounted) {
        return ApiError('Widget disposed');
      }

      // Handle response
      final statusCode = response.statusCode ?? 0;
      if (statusCode >= 200 && statusCode < 300) {
        final Map<String, dynamic> responseData = response.data;
        final loginResponse = TenantLoginResponse.fromJson(responseData);

        // Extract tokens from the correct location
        // Fix this based on your actual response structure
        final accessToken = loginResponse.unitdata?.unitdata?.accesstoken;
        final refreshToken = loginResponse.unitdata?.unitdata?.refreshtoken;

        if (accessToken != null && refreshToken != null) {
          final token = Token(
            accessToken: accessToken,
            refreshToken: refreshToken,
          );
          await FlutterSecureTokenManager().setToken(token: token);

          // Optional: Show success message
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Login successful!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else {
          print('Warning: Tokens not found in response');
        }

        return ApiSuccess(loginResponse);
      } else {
        // Handle error status codes
        String errorMessage;
        try {
          final errorData = response.data as Map<String, dynamic>;
          errorMessage =
              errorData['message'] ??
              errorData['error'] ??
              'Login failed. Status code: $statusCode';
        } catch (e) {
          errorMessage = 'Login failed. Status code: $statusCode';
        }

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
          );
        }

        return ApiError(errorMessage);
      }
    } on DioException catch (e, stackTrace) {
      print('Dio error: $e');
      print('Stack trace: $stackTrace');

      // Check if widget is still mounted
      if (!context.mounted) {
        return ApiError('Widget disposed');
      }

      String errorMessage;
      String? detailedMessage;

      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          errorMessage = 'Connection timeout. Please check your internet.';
          break;
        case DioExceptionType.badResponse:
          final statusCode = e.response?.statusCode;
          final data = e.response?.data as Map<String, dynamic>?;
          detailedMessage = data?['message'] ?? data?['error'];
          errorMessage =
              detailedMessage ?? 'Server error (Status: $statusCode)';
          break;
        case DioExceptionType.connectionError:
          errorMessage = 'Network error. Please check your connection.';
          break;
        case DioExceptionType.cancel:
          errorMessage = 'Request was cancelled.';
          break;
        default:
          errorMessage = 'Network error: ${e.message}';
      }

      // Show error in UI
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );

      return ApiError(errorMessage);
    } on FormatException catch (e) {
      // JSON parsing errors
      print('JSON parsing error: $e');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Data format error from server'),
            backgroundColor: Colors.red,
          ),
        );
      }

      return ApiError('Data format error: ${e.message}');
    } catch (e, stackTrace) {
      // Unexpected errors
      print('Unexpected error: $e');
      print('Stack trace: $stackTrace');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('An unexpected error occurred'),
            backgroundColor: Colors.red,
          ),
        );
      }
      print(" there was an unexpected error ${e}");
      return ApiError('Unexpected error: ${e.toString()}');
    }
  }

  // Optional: Clean up method if needed
  void dispose() {
    // Add any cleanup if needed
  }
}
