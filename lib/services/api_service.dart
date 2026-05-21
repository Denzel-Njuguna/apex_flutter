import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_token_manager/flutter_secure_token_manager.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();
  String get baseurl => dotenv.get("API_BASE_URL");
  late final Dio _dio;
  Dio get dio => _dio;

  void initialize() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseurl,
        connectTimeout: Duration(seconds: 30),
        receiveTimeout: Duration(seconds: 20),
      ),
    );
    _dio.interceptors.add(TokenInterceptor());
  }
}

// lib/interceptors/token_interceptor.dart

class TokenInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isAuthEndpoint = options.path.contains('/auth/login/tenant');
    // options.path.contains('/register') ||
    // options.path.contains('/refresh');

    if (isAuthEndpoint) {
      // Don't add token, just proceed
      return handler.next(options);
    }
    final token = await FlutterSecureTokenManager().getToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
      options.headers['Content-Type'] = 'application/json';
      options.headers['Accept'] = 'application/json';
      return handler.next(options);
    }

    return handler.reject(
      DioException(
        requestOptions: options,
        error: 'No valid token',
        type: DioExceptionType.unknown,
      ),
    );
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      // Token might have expired between check and request
      // Try one more time with fresh token
      final newToken = await FlutterSecureTokenManager().getToken();

      if (newToken != null) {
        // Retry the original request with new token
        final options = err.requestOptions;
        options.headers['Authorization'] = 'Bearer $newToken';
        final response = await Dio().fetch(options);
        return handler.resolve(response);
      }
    }
    return handler.next(err);
  }
}
