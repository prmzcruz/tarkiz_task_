import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../bussiness_logic/auth/auth_bloc.dart';
import '../bussiness_logic/auth/auth_event.dart';
import '../bussiness_logic/auth/auth_state.dart';
import '../core/theme/GradientBackground.dart';

class OtpScreen extends StatelessWidget {
  final otpController = TextEditingController();

  OtpScreen({super.key});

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
                  Navigator.pushReplacementNamed(context, "/loading");
                }
                if (state is AuthFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message)),
                  );
                }
              },
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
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
                      "6-Digit Code",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Enter the OTP sent to your email/phone",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                    const SizedBox(height: 40),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 20),
                      child: PinCodeTextField(
                        appContext: context,
                        length: 6,
                        controller: otpController,
                        keyboardType: TextInputType.number,
                        animationType: AnimationType.fade,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(8),
                          fieldHeight: 50,
                          fieldWidth: 40,
                          activeFillColor: Colors.teal.shade100,
                          selectedColor: Colors.teal,
                          inactiveColor: Colors.grey.shade400,
                          activeColor: Colors.teal,
                          selectedFillColor: Colors.white,
                          inactiveFillColor: Colors.white,
                        ),
                        animationDuration: Duration(milliseconds: 300),
                        enableActiveFill: true,
                        onCompleted: (v) {
                          // Trigger the Bloc event to verify OTP
                          context.read<AuthBloc>().add(OtpSubmitted(v));
                        },
                        onChanged: (value) {
                          print(value);
                        },
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        print("Resend OTP");
                      },
                      child: Center(
                        child: Text(
                          "Dont receive code? Resend OTP",
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    Center(
                      child: TextButton.icon(
                        style: ButtonStyle(
                          foregroundColor:
                              MaterialStateProperty.all(Colors.teal),
                        ),
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, "/auth");
                        },
                        icon: Icon(Icons.arrow_back_ios),
                        label: Text("Back To Login"),
                      ),
                    ),

                    SizedBox(height: 20),

                    // const SizedBox(height: 30),
                    // state is AuthLoading
                    //     ? const Center(child: CircularProgressIndicator(color: Colors.white))
                    //     : SizedBox(
                    //   width: double.infinity,
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //       context.read<AuthBloc>().add(
                    //         OtpSubmitted(otpController.text),
                    //       );
                    //     },
                    //     child: const Text("Verify"),
                    //   ),
                    // ),

                    const SizedBox(height: 20),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          context.read<AuthBloc>().add(ResendOtpRequested());
                        },
                        child: const Text("Resend OTP",
                            style: TextStyle(color: Colors.white)),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
