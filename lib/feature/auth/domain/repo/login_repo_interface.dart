abstract interface class LoginRepoInterface {
  Future<void> login();
  Future<void> googleLogin();
  Future<void> forgetPassword();
}
