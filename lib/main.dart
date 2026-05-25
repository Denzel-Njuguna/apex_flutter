import 'dart:convert';

import 'package:apex_flutter/app_theme.dart';
import 'package:apex_flutter/services/api_service.dart';
import 'package:apex_flutter/services/authenticationservice.dart';
import 'package:apex_flutter/theme_manager.dart';
import 'package:apex_flutter/views/homescreen.dart';
import 'package:apex_flutter/views/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_token_manager/flutter_secure_token_manager.dart';
import 'package:flutter_secure_token_manager/token.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  print("Successfully loaded the dotenv file");

  ApiService().initialize();

  final tokenManager = FlutterSecureTokenManager();

  tokenManager.isTokenExpired = (accessToken) async {
    try {
      if (accessToken == null) return true;
      final parts = accessToken.split('.');
      if (parts.length != 3) return true;
      final payload = utf8.decode(base64Decode(base64Url.normalize(parts[1])));
      final claims = json.decode(payload) as Map<String, dynamic>;
      if (claims.containsKey('exp')) {
        final expiry = DateTime.fromMillisecondsSinceEpoch(
          (claims['exp'] as int) * 1000,
        );
        return DateTime.now().isAfter(expiry);
      }
      return true;
    } catch (e) {
      return true;
    }
  };

  tokenManager.onTokenExpired = (refreshToken) async {
    try {
      final apiService = ApiService();
      final response = await apiService.dio.post(
        '/api/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final Token newAccessToken = Token(
          accessToken: response.data['accesstoken'],
          refreshToken: refreshToken,
        );
        // IMPORTANT: Save the new token
        await tokenManager.setToken(token: newAccessToken);
        return newAccessToken;
      }
      throw Exception('Refresh failed');
    } catch (e) {
      // Clear tokens on refresh failure
      await tokenManager.clearToken();
      throw Exception('Failed to refresh token: $e');
    }
  };

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeManager()),
        ChangeNotifierProvider(create: (_) => Authenticationservice()),
      ],
      child: const AppNavigator(),
    );
  }
}

class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  late Future<void> _authFuture;

  @override
  void initState() {
    super.initState();
    final authService = Provider.of<Authenticationservice>(
      context,
      listen: false,
    );
    _authFuture = authService.checkauthstate();
  }

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    final authService = Provider.of<Authenticationservice>(context);

    return FutureBuilder(
      future: _authFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          print('Auth check error: ${snapshot.error}');
          return MaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeManager.themeMode,
            home: const Loginscreen(),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return MaterialApp(
          title: 'APEX',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeManager.themeMode,
          home: authService.isloggedin
              ? const Homescreen()
              : const Loginscreen(),
        );
      },
    );
  }
}
