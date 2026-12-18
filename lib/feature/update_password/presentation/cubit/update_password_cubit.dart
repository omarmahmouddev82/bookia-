import 'package:bookia/feature/update_password/data/repo/update_password_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'update_password_state.dart';

class UpdatePasswordCubit extends Cubit<UpdatePasswordState> {
  UpdatePasswordCubit() : super(UpdatePasswordInitial());

  Future<void> updatePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    emit(UpdatePasswordLoading());
    final error = await UpdatePasswordRepo.updatePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
      confirmPassword: confirmPassword,
    );
    if (isClosed) return;
    if (error == null) {
      emit(UpdatePasswordSuccess());
    } 
    else {
      emit(UpdatePasswordError(error));
    }
  }
}
