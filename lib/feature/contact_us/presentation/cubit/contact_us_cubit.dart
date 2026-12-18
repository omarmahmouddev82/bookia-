import 'package:bookia/feature/contact_us/data/repo/contact_us_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsCubit() : super(ContactUsInitial());

  Future<void> sendMessage({
    required String name,
    required String email,
    required String subject,
    required String message,
  }) async {
    emit(ContactUsLoading());
    final error = await ContactUsRepo.sendMessage(
      name: name,
      email: email,
      subject: subject,
      message: message,
    );
    if (isClosed) return;
    if (error == null) {
      emit(ContactUsSuccess());
    } 
    else {
      emit(ContactUsError(error));
    }
  }
}
