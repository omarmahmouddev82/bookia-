part of 'faq_cubit.dart';

@immutable
sealed class FaqState {}

final class FaqInitial extends FaqState {}

final class FaqLoading extends FaqState {}
final class FaqSuccess extends FaqState {
  final List<FaqModel> faqs;
  FaqSuccess(this.faqs);
}
final class FaqError extends FaqState {
  final String message;
  FaqError(this.message);
}
