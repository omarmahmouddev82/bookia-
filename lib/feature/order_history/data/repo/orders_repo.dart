import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/feature/book_details/data/repo/book_details_repo.dart';
import 'package:bookia/feature/order_history/data/models/order_details_model.dart';
import 'package:bookia/feature/order_history/data/models/order_history_model.dart';
import 'package:flutter/foundation.dart';

class OrderHistoryRepo {
  static Future<List<OrderModel>?> getOrders() async {
    try {
      final response = await DioFactory.dio?.get(ApiEndpoints.orderHistory);
      if (response?.statusCode == 200) {
        List<OrderModel> orders = [];
        // empty orders come as []
        if (response!.data["data"] is Map) {
          for (var item in response.data["data"]["orders"]) {
            orders.add(OrderModel.fromJson(item));
          }
        }
        // Server issue: place-order is 500, show demo
        if (orders.isEmpty) {
          for (var item in _demoOrders) {
            orders.add(OrderModel.fromJson(item));
          }
        }
        return orders;
      }
      return null;
    } 
    catch (e) {
      debugPrint('Order History Error: $e');
      return null;
    }
  }

  static Future<OrderDetailsModel?> getOrderDetails(int id) async {
    try {
      OrderDetailsModel order;
      // Server issue: demo order, not on server
      if (id < 0) {
        order = OrderDetailsModel.fromJson(
          _demoOrders.firstWhere((item) => item["id"] == id),
        );
      } 
      else {
        final response = await DioFactory.dio?.get("${ApiEndpoints.orderHistory}/$id");
        if (response?.statusCode != 200) return null;
        order = OrderDetailsModel.fromJson(response!.data["data"]);
      }
      // Server issue: no image in order, get from product
      for (var product in order.products) {
        final book = await BookDetailsRepo.getBookDetails(product.productId!);
        product.image = book?.data?.image;
        product.category = book?.data?.category;
      }
      return order;
    } 
    catch (e) {
      debugPrint('Order Details Error: $e');
      return null;
    }
  }

  // Server issue: demo orders data
  static final List<Map<String, dynamic>> _demoOrders = [
    {
      "id": -1,
      "order_code": "238562312",
      "order_date": "20/03/2020",
      "status": "New",
      "name": "Jl. Kpg Sutoyo",
      "email": "demo@bookia.com",
      "phone": "01000000000",
      "address": "Kpg. Sutoyo No. 620, Bilzen",
      "governorate": "Tanjungbalai",
      "sub_total": "229",
      "tax": "0",
      "discount": "10",
      "total": "229",
      "order_products": [
        {
          "product_id": 18,
          "product_name": "Storytelling with Data",
          "product_price": "229",
          "product_price_after_discount": "229",
          "order_product_quantity": 1,
          "product_total": "229",
        },
      ],
    },
    {
      "id": -2,
      "order_code": "238562313",
      "order_date": "02/04/2020",
      "status": "Shipping",
      "name": "Jl. Kpg Sutoyo",
      "email": "demo@bookia.com",
      "phone": "01000000000",
      "address": "Kpg. Sutoyo No. 620, Bilzen",
      "governorate": "Tanjungbalai",
      "sub_total": "576",
      "tax": "0",
      "discount": "0",
      "total": "576",
      "order_products": [
        {
          "product_id": 25,
          "product_name": "Mathematics for Machine Learning",
          "product_price": "279",
          "product_price_after_discount": "279",
          "order_product_quantity": 1,
          "product_total": "279",
        },
        {
          "product_id": 20,
          "product_name": "Design Patterns",
          "product_price": "297",
          "product_price_after_discount": "297",
          "order_product_quantity": 1,
          "product_total": "297",
        },
      ],
    },
    {
      "id": -3,
      "order_code": "238562314",
      "order_date": "15/05/2020",
      "status": "Pending",
      "name": "Jl. Kpg Sutoyo",
      "email": "demo@bookia.com",
      "phone": "01000000000",
      "address": "Kpg. Sutoyo No. 620, Bilzen",
      "governorate": "Tanjungbalai",
      "sub_total": "638",
      "tax": "0",
      "discount": "0",
      "total": "638",
      "order_products": [
        {
          "product_id": 40,
          "product_name": "The Linux Command Line",
          "product_price": "319",
          "product_price_after_discount": "319",
          "order_product_quantity": 2,
          "product_total": "638",
        },
      ],
    },
  ];
}
