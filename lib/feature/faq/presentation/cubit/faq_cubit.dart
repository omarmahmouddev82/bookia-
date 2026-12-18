import 'package:bookia/feature/faq/data/models/faq_model.dart';
import 'package:bookia/feature/faq/data/repo/faq_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'faq_state.dart';

class FaqCubit extends Cubit<FaqState> {
  FaqCubit() : super(FaqInitial());

  Future<void> getFaqs() async {
    emit(FaqLoading());
    final (faqs, error) = await FaqRepo.getFaqs();
    // screen closed, stop
    if (isClosed) return;
    if (faqs != null) {
      emit(FaqSuccess(faqs));
    } 
    else {
      emit(FaqError(error ?? "Something went wrong"));
    }
  }
}
