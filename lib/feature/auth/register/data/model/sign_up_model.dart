import 'package:qahwa/feature/auth/register/domain/entity/sign_up_entity.dart';

class SignUpModel {
  final String? userName;
  final String? email;
  final String? password;
  final String? confirmPassword;

  SignUpModel({this.userName, this.email, this.password, this.confirmPassword});
  SignUpEntity toEntity() => SignUpEntity(
    userName: userName ?? '',
    email: email ?? '',
    password: password ?? '',
    confirmPassword: confirmPassword ?? '',
  );
}
