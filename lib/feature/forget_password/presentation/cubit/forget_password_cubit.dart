import 'package:bookia/feature/forget_password/data/repo/forget_password_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit() : super(ForgetPasswordInitial());

  Future<void> sendCode(String email) async {
    emit(SendCodeLoading());
    final error = await ForgetPasswordRepo.forgetPassword(email);
    if (isClosed) return;
    if (error == null) {
      emit(SendCodeSuccess());
    } else {
      emit(SendCodeError(error));
    }
  }

  Future<void> checkCode(String email, String code) async {
    emit(CheckCodeLoading());
    final error = await ForgetPasswordRepo.checkCode(email, code);
    if (isClosed) return;
    if (error == null) {
      emit(CheckCodeSuccess());
    } else {
      emit(CheckCodeError(error));
    }
  }
}
