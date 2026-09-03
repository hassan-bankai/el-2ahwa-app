import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/auth/register/domain/entity/sign_up_entity.dart';
import 'package:qahwa/feature/auth/register/domain/usecase/sign_up_usecase.dart';
import 'package:qahwa/feature/auth/register/presentation/view_model/cubit/sign_up_intent.dart';

part 'sign_up_state.dart';

@injectable
class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase _signUpUseCase;

  SignUpCubit(this._signUpUseCase) : super(SignUpInitial());

  Future<void> intent(SignUpIntent intent) async {
    if (intent is! SignUpSubmitted) return;

    // Confirm password validation
    if (intent.password != intent.confirmPassword) {
      emit(const SignUpFailure('Passwords do not match'));
      return;
    }

    emit(SignUpLoading());

    try {
      final user = await _signUpUseCase.invoke(
        SignUpEntity(
          userName: intent.userName,
          email: intent.email,
          password: intent.password,
          confirmPassword: intent.confirmPassword,
        ),
      );

      emit(SignUpSuccess(user));
    } catch (e) {
      emit(SignUpFailure(_getErrorMessage(e)));
    }
  }

  String _getErrorMessage(Object error) {
    final message = error.toString();

    if (message.startsWith('Exception: ')) {
      return message.replaceFirst('Exception: ', '');
    }

    return message;
  }
}
