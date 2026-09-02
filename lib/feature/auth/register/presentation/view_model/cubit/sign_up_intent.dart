sealed class SignUpIntent {
  const SignUpIntent();
}

class SignUpSubmitted extends SignUpIntent {
  final String userName;
  final String email;
  final String password;
  final String confirmPassword;

  const SignUpSubmitted({
    required this.userName,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
}
