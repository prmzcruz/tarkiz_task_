import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bussiness_logic/auth/auth_bloc.dart';
import '../bussiness_logic/auth/auth_event.dart';
import '../bussiness_logic/auth/auth_state.dart';
import '../core/theme/AppTextField.dart';
import '../core/theme/GradientBackground.dart';


class RegisterScreen extends StatelessWidget {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is AuthSuccess) {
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
                      const Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Fill in your details to get started",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 40),

                      AppTextField(controller: nameController, hint: "Full Name"),
                      const SizedBox(height: 16),
                      AppTextField(controller: emailController, hint: "Email Address"),
                      const SizedBox(height: 16),
                      AppTextField(controller: passwordController, hint: "Password", obscure: true),
                      const SizedBox(height: 16),
                      AppTextField(controller: confirmPasswordController, hint: "Confirm Password", obscure: true),

                      const SizedBox(height: 30),
                      state is AuthLoading
                          ? const Center(child: CircularProgressIndicator(color: Colors.white))
                          : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<AuthBloc>().add(
                              RegisterSubmitted(
                                nameController.text,
                                emailController.text,
                                passwordController.text,
                                confirmPasswordController.text,
                              ),
                            );
                          },
                          child: const Text("Register"),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton(
                          onPressed: () => Navigator.pushReplacementNamed(context, "/login"),
                          child: const Text("Already have an account? Login", style: TextStyle(color: Colors.white)),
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
