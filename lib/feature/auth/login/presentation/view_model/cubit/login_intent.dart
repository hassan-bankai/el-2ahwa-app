sealed class LoginIntent {
  const LoginIntent();
}

class LoginSubmitted extends LoginIntent {
  final String email;
  final String password;

  const LoginSubmitted({required this.email, required this.password});
}

class GoogleLoginPressed extends LoginIntent {
  const GoogleLoginPressed();
}

class ForgotPasswordSubmitted extends LoginIntent {
  final String email;

  const ForgotPasswordSubmitted({required this.email});
}
