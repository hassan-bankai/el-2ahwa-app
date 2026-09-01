abstract interface class LoginDataSourceInterface {
  Future<void> login();
  Future<void> googleLogin();
  Future<void> forgetPassword();
}
