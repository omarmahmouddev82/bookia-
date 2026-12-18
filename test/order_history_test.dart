import 'package:bookia/feature/order_history/data/models/order_details_model.dart';
import 'package:bookia/feature/order_history/data/models/order_history_model.dart';
import 'package:bookia/feature/order_history/presentation/cubit/order_history_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // samples from postman
  group('models', () {
    test('order from json', () {
      final order = OrderModel.fromJson({
        "id": 51,
        "order_code": "00051",
        "order_date": "2023-08-14",
        "status": "New",
        "total": "130.51",
      });
      expect(order.id, 51);
      expect(order.orderCode, "00051");
      expect(order.orderDate, "2023-08-14");
      expect(order.total, "130.51");
    });

    test('order details from json', () {
      final order = OrderDetailsModel.fromJson({
        "id": 52,
        "order_code": "00052",
        "total": "594.03",
        "name": "mohammed",
        "address": "tanta",
        "governorate": "Menofia",
        "sub_total": "594.03",
        "discount": 0,
        "order_products": [
          {
            "product_id": 2,
            "product_name": "doloremque",
            "order_product_quantity": 3,
            "product_total": "391.53",
          },
        ],
      });
      expect(order.orderCode, "00052");
      expect(order.name, "mohammed");
      expect(order.discount, "0");
      expect(order.products.length, 1);
      expect(order.products.first.name, "doloremque");
      expect(order.products.first.quantity, 3);
    });

    test('order details without products', () {
      final order = OrderDetailsModel.fromJson({"id": 1});
      expect(order.products, isEmpty);
    });
  });

  // no server in tests
  group('cubit', () {
    test('starts with initial', () {
      final cubit = OrderHistoryCubit();
      expect(cubit.state, isA<OrderHistoryInitial>());
      cubit.close();
    });

    test('get orders without server => error', () async {
      final cubit = OrderHistoryCubit();
      final states = <OrderHistoryState>[];
      final sub = cubit.stream.listen(states.add);
      await cubit.getOrders();
      // wait last state
      await Future.delayed(Duration.zero);
      expect(states[0], isA<OrdersLoading>());
      expect(states[1], isA<OrdersError>());
      await sub.cancel();
      await cubit.close();
    });

    test('demo order details => success', () async {
      final cubit = OrderHistoryCubit();
      final states = <OrderHistoryState>[];
      final sub = cubit.stream.listen(states.add);
      await cubit.getOrderDetails(-1);
      // wait last state
      await Future.delayed(Duration.zero);
      expect(states[0], isA<OrderDetailsLoading>());
      expect(states[1], isA<OrderDetailsSuccess>());
      final order = (states[1] as OrderDetailsSuccess).order;
      expect(order.orderCode, "238562312");
      expect(order.products, isNotEmpty);
      await sub.cancel();
      await cubit.close();
    });

    test('no emit after close', () async {
      final cubit = OrderHistoryCubit();
      final future = cubit.getOrderDetails(-1);
      await cubit.close();
      await future;
      expect(cubit.isClosed, true);
    });
  });
}
