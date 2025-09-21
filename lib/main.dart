import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarkiz_task/presentation/Auth_screen.dart';
import 'package:tarkiz_task/presentation/loading_screen.dart';
import 'package:tarkiz_task/presentation/login_screen.dart';
import 'package:tarkiz_task/presentation/otp_screen.dart';
import 'package:tarkiz_task/presentation/register_screen.dart';
import 'package:tarkiz_task/presentation/sucess_screen.dart';

import 'bussiness_logic/auth/auth_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      initialRoute: "/auth",
      routes: {
        '/auth': (_) => AuthScreen(),
        "/login": (_) => LoginScreen(),
        "/register": (_) => RegisterScreen(),
        "/otp": (_) => OtpScreen(),
        "/loading": (_) => LoadingScreen(),
        "/success": (_) => SuccessScreen(),
      },
    );
  }
}
