class SignUpEntity {
  final String userName;
  final String email;
  final String password;
  final String confirmPassword;

  SignUpEntity({
    required this.userName,
    required this.email,
    required this.password,

    required this.confirmPassword,
  });
}
