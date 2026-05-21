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
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  print("successfully loaded teh dotenvfile");
  ApiService().initialize();
  FlutterSecureTokenManager().isTokenExpired = (accesstoken) async {
    try {
      final parts = accesstoken?.split('.');
      if (parts == null || parts.length != 3) return true;
      final payload = utf8.decode(base64Decode(base64Url.normalize(parts[1])));
      final claims = json.decode(payload) as Map<String, dynamic>;
      if (claims.containsKey('exp')) {
        final expiry = DateTime.fromMillisecondsSinceEpoch(
          claims['exp'] * 1000,
        );
        return DateTime.now().isAfter(expiry);
      }
      return true;
    } catch (e) {
      return true;
    }
  };
  FlutterSecureTokenManager().onTokenExpired = (refreshToken) async {
    try {
      final apiservice = ApiService();
      final response = await apiservice.dio.post(
        '/api/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        return response.data['access_token'];
      }
      throw Exception('Refresh failed');
    } catch (e) {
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

// CHANGE 1: Convert to StatefulWidget
class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  // CHANGE 2: Store the future
  late Future<void> _authFuture;

  @override
  void initState() {
    super.initState();
    // Get authService without listening (prevents rebuild loop)
    final authService = Provider.of<Authenticationservice>(
      context,
      listen: false,
    );
    // Store the future - this runs only once
    _authFuture = authService.checkauthstate();
  }

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    final authService = Provider.of<Authenticationservice>(context);

    // CHANGE 3: Use stored future
    return FutureBuilder(
      future: _authFuture,
      builder: (context, snapshot) {
        // CHANGE 4: Add error handling
        if (snapshot.hasError) {
          return MaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeManager.themeMode,
            home: const Loginscreen(),
          );
        }

        // Show splash screen while checking
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        // After check is complete, show appropriate screen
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
