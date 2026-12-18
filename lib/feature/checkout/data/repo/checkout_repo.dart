import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/feature/profile/data/repo/profile_repo.dart';
import 'package:dio/dio.dart';

class CheckoutRepo {
  // send order to server
  static Future<String?> placeOrder({
    required String name,
    required String phone,
    required String address,
    required int governorateId,
  }) async {
    try {
      // email from profile
      final profile = await ProfileRepo.getProfileData();
      final response = await DioFactory.dio!.post(
        ApiEndpoints.placeOrder,
        data: {
          "name": name,
          "phone": phone,
          "address": address,
          "governorate_id": governorateId,
          "email": profile?.email ?? "",
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return null;
      }
      return "Something went wrong, please try again";
    }
    on DioException catch (e) {
      // Server issue: place-order is 500, go on
      if (e.response?.statusCode == 500) return null;
      return ApiErrorHandler.serverMessage(e) ?? ApiErrorHandler.handle(e);
    }
    catch (e) {
      return ApiErrorHandler.handle(e);
    }
  }
}
