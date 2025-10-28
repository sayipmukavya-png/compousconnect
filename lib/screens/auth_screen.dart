import 'package:flutter/material.dart';
import '../constants/colors.dart';

class AuthScreen extends StatefulWidget {
  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true; // Toggle between login/signup
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _submit() {
    // Mock authentication: navigate to home
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
          child: Column(
            children: [
              Spacer(),
              Text(
                isLogin ? 'Welcome Back!' : 'Create Account',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                isLogin
                    ? 'Login to access your account'
                    : 'Sign up to join Campus Connect',
                style: TextStyle(color: AppColors.muted, fontSize: 14),
              ),
              SizedBox(height: 24),
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email),
                        ),
                      ),
                      SizedBox(height: 16),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(isLogin ? 'Login' : 'Sign Up',
                            style: TextStyle(fontSize: 16)),
                      ),
                      SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () {
                          // Google login mock
                          Navigator.pushReplacementNamed(context, '/home');
                        },
                        icon: Icon(Icons.login, color: AppColors.primary),
                        label: Text('Continue with Google',
                            style: TextStyle(color: AppColors.primary)),
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),
              TextButton(
                onPressed: () {
                  setState(() {
                    isLogin = !isLogin;
                  });
                },
                child: Text(
                  isLogin
                      ? "Don't have an account? Sign up"
                      : "Already have an account? Login",
                  style: TextStyle(color: AppColors.primary),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
