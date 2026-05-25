import 'package:apex_flutter/components/loginscreencomponents/appformcardcontainer.dart';
import 'package:apex_flutter/components/loginscreencomponents/appformlabel.dart';
import 'package:apex_flutter/components/loginscreencomponents/custombutton.dart';
import 'package:apex_flutter/components/loginscreencomponents/customcheckbox.dart';
import 'package:apex_flutter/components/loginscreencomponents/passwordfield.dart';
import 'package:apex_flutter/components/loginscreencomponents/phonenumberfield.dart';
import 'package:apex_flutter/services/login_service.dart';
import 'package:apex_flutter/constants/appcolors.dart';
import 'package:apex_flutter/constants/userdefinedtypes.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _agreedToTerms = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // App logo/title
              const Center(
                child: Text(
                  'APEX',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                height: 500,
                child: Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.9,
                    child: FormCard(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AppFormLabel(text: 'EMAIL ADDRESS'),
                            Emailfield(
                              controller: _emailController,
                              hintText: "name@example.com",
                            ),
                            const SizedBox(height: 20),
                            const AppFormLabel(text: 'PASSWORD'),
                            AppPasswordField(
                              controller: _passwordController,
                              hintText: '••••••••',
                              labelText: 'Password',
                            ),
                            const SizedBox(height: 20),
                            AppPrimaryButton(
                              text: _isLoading ? "LOGGING IN..." : "LOGIN",
                              onPressed: _isLoading ? null : _handleLogin,
                            ),
                            const SizedBox(height: 16),
                            AppCheckbox(
                              value: _agreedToTerms,
                              onChanged: (value) {
                                setState(() {
                                  _agreedToTerms = value;
                                });
                              },
                              label: RichText(
                                text: TextSpan(
                                  style: DefaultTextStyle.of(context).style
                                      .copyWith(
                                        fontSize: 12,
                                        decoration: TextDecoration.none,
                                      ),
                                  children: const [
                                    TextSpan(text: 'I agree to the '),
                                    TextSpan(
                                      text: 'Terms of Service',
                                      style: TextStyle(
                                        color: AppColors.brandGreen,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(text: ' and '),
                                    TextSpan(
                                      text: 'Privacy Policy',
                                      style: TextStyle(
                                        color: AppColors.brandGreen,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Check if terms are agreed
    if (!_agreedToTerms) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to the Terms of Service and Privacy Policy',
          ),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Check if already loading
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Create login data object
      final loginData = Logindata(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      print("About to send the data to the login service");

      // Create instance of login service
      final loginService = LoginService();

      // Make login request
      final result = await loginService.login(loginData, context);

      // Check if widget is still mounted
      if (!mounted) return;

      // Handle response using sealed class
      switch (result) {
        case ApiSuccess<TenantLoginResponse>():
          // Login successful
          print('Login successful!');
          print(
            'Welcome: ${result.data.unitdata?.unitdata?.username ?? 'User'}',
          );

          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Welcome back, ${result.data.unitdata?.unitdata?.username ?? 'User'}!',
              ),
              backgroundColor: AppColors.brandGreen,
              duration: const Duration(seconds: 2),
            ),
          );

          // Navigate to home screen after a short delay
          await Future.delayed(const Duration(milliseconds: 500));

          if (mounted) {
            // Replace with your actual home route
            Navigator.pushReplacementNamed(context, '/home');
          }
          break;

        case ApiError<TenantLoginResponse>():
          // Login failed
          print('Login failed: ${result.message}');

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result.message ?? 'Login failed. Please try again.',
              ),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
          break;
      }
    } catch (e) {
      // Handle unexpected errors
      print('Unexpected error: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('An unexpected error occurred. Please try again.'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
