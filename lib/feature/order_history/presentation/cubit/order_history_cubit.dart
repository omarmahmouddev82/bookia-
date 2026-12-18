import 'package:bookia/feature/order_history/data/models/order_details_model.dart';
import 'package:bookia/feature/order_history/data/models/order_history_model.dart';
import 'package:bookia/feature/order_history/data/repo/orders_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'order_history_state.dart';

class OrderHistoryCubit extends Cubit<OrderHistoryState> {
  OrderHistoryCubit() : super(OrderHistoryInitial());

  Future<void> getOrders() async {
    emit(OrdersLoading());
    final orders = await OrderHistoryRepo.getOrders();
    // screen closed, stop
    if (isClosed) return;
    if (orders != null) {
      emit(OrdersSuccess(orders));
    } 
    else {
      emit(OrdersError("Something went wrong"));
    }
  }

  Future<void> getOrderDetails(int id) async {
    emit(OrderDetailsLoading());
    final order = await OrderHistoryRepo.getOrderDetails(id);
    // screen closed, stop
    if (isClosed) return;
    if (order != null) {
      emit(OrderDetailsSuccess(order));
    } 
    else {
      emit(OrderDetailsError("Something went wrong"));
    }
  }
}
