abstract class AuthEvent {}

class LoginSubmitted extends AuthEvent {
  final String email;
  final String password;
  LoginSubmitted(this.email, this.password);
}

class RegisterSubmitted extends AuthEvent {
  final String email;
  final String password;
  final String phone;
  final String confirmpassword;
  RegisterSubmitted(this.email, this.password, this.phone,this.confirmpassword);
}

class OtpSubmitted extends AuthEvent {
  final String otp;
  OtpSubmitted(this.otp);
}
class ResendOtpRequested extends AuthEvent {}
