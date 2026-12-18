part of 'order_history_cubit.dart';

@immutable
sealed class OrderHistoryState {}

final class OrderHistoryInitial extends OrderHistoryState {}

final class OrdersLoading extends OrderHistoryState {}
final class OrdersSuccess extends OrderHistoryState {
  final List<OrderModel> orders;
  OrdersSuccess(this.orders);
}
final class OrdersError extends OrderHistoryState {
  final String message;
  OrdersError(this.message);
}

final class OrderDetailsLoading extends OrderHistoryState {}
final class OrderDetailsSuccess extends OrderHistoryState {
  final OrderDetailsModel order;
  OrderDetailsSuccess(this.order);
}
final class OrderDetailsError extends OrderHistoryState {
  final String message;
  OrderDetailsError(this.message);
}
