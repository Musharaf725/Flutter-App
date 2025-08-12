part of 'login_bloc.dart';

enum SubmissionStatus { initial, invalid, submitting, success, failure }

class LoginState extends Equatable {
  final String email;
  final String password;
  final bool emailValid;
  final bool passwordValid;
  final SubmissionStatus submissionStatus;

  const LoginState({
    this.email = '',
    this.password = '',
    this.emailValid = false,
    this.passwordValid = false,
    this.submissionStatus = SubmissionStatus.initial,
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? emailValid,
    bool? passwordValid,
    SubmissionStatus? submissionStatus,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      emailValid: emailValid ?? this.emailValid,
      passwordValid: passwordValid ?? this.passwordValid,
      submissionStatus: submissionStatus ?? this.submissionStatus,
    );
  }

  @override
  List<Object?> get props => [email, password, emailValid, passwordValid, submissionStatus];
}