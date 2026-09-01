import 'package:json_annotation/json_annotation.dart';
import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';

part 'login_model.g.dart';

@JsonSerializable()
class LoginModel {
  final String email;
  final String password;

  LoginModel({required this.email, required this.password});

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
  LoginEntity toEntity() => LoginEntity(email: email, password: password);
}
