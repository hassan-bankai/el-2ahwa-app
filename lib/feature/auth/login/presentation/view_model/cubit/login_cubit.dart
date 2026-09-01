import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';
import 'package:qahwa/feature/auth/login/domain/usecase/forget_password_usecase.dart';
import 'package:qahwa/feature/auth/login/domain/usecase/google_login_usecase.dart';
import 'package:qahwa/feature/auth/login/domain/usecase/login_usecase.dart';
import 'package:qahwa/feature/auth/login/presentation/view_model/cubit/login_intent.dart';

part 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;
  final GoogleLoginUsecase _googleLoginUseCase;
  final ForgetPasswordUseCase _forgotPasswordUseCase;

  LoginCubit(
    this._loginUseCase,
    this._googleLoginUseCase,
    this._forgotPasswordUseCase,
  ) : super(const LoginInitial());

  Future<void> intent(LoginIntent intent) async {
    switch (intent) {
      case LoginSubmitted():
        await _login(intent);

      case GoogleLoginPressed():
        await _googleLogin();

      case ForgotPasswordSubmitted():
        await _forgotPassword(intent);
    }
  }

  Future<void> _login(LoginSubmitted intent) async {
    emit(const LoginLoading());

    try {
      final entity = LoginEntity(
        email: intent.email,
        password: intent.password,
      );

      await _loginUseCase.invoke(entity);

      emit(const LoginSuccess());
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  Future<void> _googleLogin() async {
    emit(const LoginLoading());

    try {
      await _googleLoginUseCase.invoke();

      emit(const LoginSuccess());
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  Future<void> _forgotPassword(ForgotPasswordSubmitted intent) async {
    emit(const LoginLoading());

    try {
      await _forgotPasswordUseCase.invoke(intent.email);

      emit(const LoginSuccess());
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
