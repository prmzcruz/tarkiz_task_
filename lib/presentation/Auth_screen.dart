import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bussiness_logic/auth/auth_bloc.dart';
import '../bussiness_logic/auth/auth_event.dart';
import '../bussiness_logic/auth/auth_state.dart';
import '../core/theme/AppTextField.dart';
import '../core/theme/GradientBackground.dart';


enum AuthMode { login, register }

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  AuthMode _authMode = AuthMode.login;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final mobileController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is AuthSuccess && _authMode == AuthMode.register) {
                  Navigator.pushReplacementNamed(context, "/otp");
                }
                if (state is AuthSuccess && _authMode == AuthMode.login) {
                  Navigator.pushReplacementNamed(context, "/otp");
                }
                if (state is AuthFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message)),
                  );
                }
              },
              builder: (context, state) {
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      // Logo + Title
                      Row(
                        children: [
                          Image.asset(
                            "assets/logo.png",
                            height: 40,
                          ),
                          const SizedBox(width: 10),

                        ],
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        "Start Your Journey With Us",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Sign in/up to enjoy the best hrms experience",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Toggle buttons (Login / Register)
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _authMode == AuthMode.login
                                    ? const Color(0xFF00C6A7)
                                    : Colors.grey.shade300,
                                foregroundColor: _authMode == AuthMode.login
                                    ? Colors.white
                                    : Colors.black87,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                setState(() => _authMode = AuthMode.login);
                              },
                              child: const Text("Login"),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _authMode == AuthMode.register
                                    ? const Color(0xFF00C6A7)
                                    : Colors.grey.shade300,
                                foregroundColor: _authMode == AuthMode.register
                                    ? Colors.white
                                    : Colors.black87,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                setState(() => _authMode = AuthMode.register);
                              },
                              child: const Text("Register"),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Email
                      AppTextField(controller: emailController, hint: "Email Address*"),
                      const SizedBox(height: 16),

                      // Password
                      AppTextField(
                        controller: passwordController,
                        hint: "Password*",
                        obscure: true,
                      ),
                      const SizedBox(height: 16),

                      // Mobile (only for Register)
                      if (_authMode == AuthMode.register) ...[
                        AppTextField(
                          controller: mobileController,
                          hint: "Mobile Number*",
                          //keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 16),
                      ],

                      if (_authMode == AuthMode.login)
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Forgot password?",
                              style: TextStyle(color: Colors.teal),
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),

                      // Submit Button
                      state is AuthLoading
                          ? const Center(child: CircularProgressIndicator())
                          : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade400,
                            foregroundColor: Colors.black87,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            if (_authMode == AuthMode.login) {
                              context.read<AuthBloc>().add(
                                LoginSubmitted(
                                  emailController.text,
                                  passwordController.text,
                                ),
                              );
                            } else {
                              context.read<AuthBloc>().add(
                                RegisterSubmitted(
                                  "",
                                  emailController.text,
                                  passwordController.text,
                                  passwordController.text,
                                ),
                              );
                            }
                          },
                          child: Text(_authMode == AuthMode.login ? "Login" : "Register"),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
