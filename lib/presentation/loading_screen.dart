import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {


  const LoadingScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    // Navigate after 2 seconds (2000 milliseconds)
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, "/success");
    });

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF00C6A7), // top teal/aqua
              Color(0xFFFFFFFF), // bottom white
            ],
          ),
        ),
        child: Center(
          child: Image.asset(
            'assets/Frame.png',
            width: 250,
            height: 250,
          ),
        ),
      ),
    );
  }
}

