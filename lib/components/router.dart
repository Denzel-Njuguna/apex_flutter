// lib/core/routes/router.dart
import 'package:apex_flutter/bottomnavmainwrapper.dart';
import 'package:apex_flutter/constants/approutes.dart';
import 'package:apex_flutter/views/fixesscreen.dart';
import 'package:apex_flutter/views/login.dart';
import 'package:apex_flutter/views/paymentsscreen.dart';
import 'package:apex_flutter/views/profilescreen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const Loginscreen());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const MainWrapper());

      case AppRoutes.payments:
        return MaterialPageRoute(builder: (_) => const PaymentsScreen());

      case AppRoutes.fixes:
        return MaterialPageRoute(builder: (_) => const FixesScreen());

      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const Profilescreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
