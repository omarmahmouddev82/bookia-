import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:dio/dio.dart';

class UpdatePasswordRepo {
  // change user password
  static Future<String?> updatePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final response = await DioFactory.dio?.post(
        ApiEndpoints.updatePassword,
        data: {
          "current_password": currentPassword,
          "new_password": newPassword,
          "new_password_confirmation": confirmPassword,
        },
      );
      if (response?.statusCode == 200 || response?.statusCode == 201) {
        return null;
      }
      return "Something went wrong, please try again";
    } 
    on DioException catch (e) {
      return ApiErrorHandler.serverMessage(e) ?? ApiErrorHandler.handle(e);
    } 
    catch (e) {
      return ApiErrorHandler.handle(e);
    }
  }
}
