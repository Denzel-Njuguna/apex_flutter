// lib/presentation/screens/main_wrapper.dart (with PageView)
import 'package:apex_flutter/components/appbottomnav.dart';
import 'package:apex_flutter/views/fixesscreen.dart';
import 'package:apex_flutter/views/homescreen.dart';
import 'package:apex_flutter/views/paymentsscreen.dart';
import 'package:apex_flutter/views/profilescreen.dart';
import 'package:flutter/material.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: const [
          Homescreen(),
          PaymentsScreen(),
          FixesScreen(),
          Profilescreen(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        selectedIndex: _currentIndex,
        onTap: (index) {
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        items: const [
          NavItem(icon: Icons.home_rounded, label: 'HOME'),
          NavItem(
            icon: Icons.account_balance_wallet_outlined,
            label: 'PAYMENTS',
          ),
          NavItem(icon: Icons.build_outlined, label: 'FIXES'),
          NavItem(icon: Icons.person_outline, label: 'PROFILE'),
        ],
      ),
    );
  }
}
