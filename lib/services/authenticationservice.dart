import 'package:apex_flutter/constants/approutes.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authenticationservice extends ChangeNotifier {
  bool _isLoggedin = false;

  bool get isloggedin => _isLoggedin;

  Future<void> checkauthstate() async {
    final prefs = await SharedPreferences.getInstance();
    final loginstate = prefs.getString('isloggedin');
    if (loginstate == "true") {
      _isLoggedin = true;
      notifyListeners();
    } else {
      _isLoggedin = false;
      notifyListeners();
    }
  }

  Future<void> setloginstate(
    String usertoken,
    String username,
    BuildContext context,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', usertoken);
    await prefs.setString('isloggedin', 'true');
    await prefs.setString('username', username);
    _isLoggedin = true;
    notifyListeners();
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  Future<void> deletelogininstance(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isloggedin');
    await prefs.remove('token');
    _isLoggedin = false;
    notifyListeners();
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }
}
