import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 2));
      if (event.email == "test@test.com" && event.password == "1234") {
        emit(AuthSuccess());
      } else {
        emit(AuthFailure("Invalid credentials"));
      }
    });

    on<RegisterSubmitted>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 2));

      emit(AuthSuccess());
    });


    on<OtpSubmitted>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 2));
      if (event.otp == "123456") {
        emit(AuthSuccess());
      } else {
        emit(AuthFailure("Invalid OTP"));
      }
    });

    on<ResendOtpRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await Future.delayed(const Duration(seconds: 2)); // call repository.resendOtp()
        // if success:
        emit(OtpSent("OTP resent to your phone/email"));
      } catch (e) {
        emit(AuthFailure("Failed to resend OTP"));
      }
    });
  }
}
