import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../repositories/auth_repository.dart';
import '../../utils/validators.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository auth;
  LoginBloc({required this.auth}) : super(const LoginState()) {
    on<EmailChanged>((e, emit) {
      emit(state.copyWith(email: e.email, emailValid: Validators.isEmail(e.email)));
    });
    on<PasswordChanged>((e, emit) {
      emit(state.copyWith(password: e.password, passwordValid: Validators.isPasswordStrong(e.password)));
    });
    on<LoginSubmitted>((e, emit) async {
      if (!state.emailValid || !state.passwordValid) {
        emit(state.copyWith(submissionStatus: SubmissionStatus.invalid));
        return;
      }
      emit(state.copyWith(submissionStatus: SubmissionStatus.submitting));
      try {
        final ok = await auth.login(email: state.email, password: state.password);
        emit(state.copyWith(submissionStatus: ok ? SubmissionStatus.success : SubmissionStatus.failure));
      } catch (_) {
        emit(state.copyWith(submissionStatus: SubmissionStatus.failure));
      }
    });
  }
}