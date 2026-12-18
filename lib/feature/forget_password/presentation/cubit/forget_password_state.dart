part of 'forget_password_cubit.dart';

@immutable
sealed class ForgetPasswordState {}

final class ForgetPasswordInitial extends ForgetPasswordState {}

final class SendCodeLoading extends ForgetPasswordState {}

final class SendCodeSuccess extends ForgetPasswordState {}

final class SendCodeError extends ForgetPasswordState {
  final String message;
  SendCodeError(this.message);
}

final class CheckCodeLoading extends ForgetPasswordState {}

final class CheckCodeSuccess extends ForgetPasswordState {}

final class CheckCodeError extends ForgetPasswordState {
  final String message;
  CheckCodeError(this.message);
}
