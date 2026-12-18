import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:dio/dio.dart';

class ForgetPasswordRepo {
  // send reset code
  static Future<String?> forgetPassword(String email) async {
    try {
      final response = await DioFactory.dio?.post(
        ApiEndpoints.forgetPassword,
        data: {"email": email},
      );
      if (response?.statusCode == 200 || response?.statusCode == 201) {
        return null;
      }
      return "Something went wrong, please try again";
    } on DioException catch (e) {
      return ApiErrorHandler.serverMessage(e) ?? ApiErrorHandler.handle(e);
    } catch (e) {
      return ApiErrorHandler.handle(e);
    }
  }

  // check reset code
  static Future<String?> checkCode(String email, String code) async {
    try {
      final response = await DioFactory.dio?.post(
        ApiEndpoints.checkForgetPassword,
        data: {"email": email, "verify_code": int.parse(code)},
      );
      if (response?.statusCode == 200 || response?.statusCode == 201) {
        return null;
      }
      return "Something went wrong, please try again";
    } on DioException catch (e) {
      return ApiErrorHandler.serverMessage(e) ?? ApiErrorHandler.handle(e);
    } catch (e) {
      return ApiErrorHandler.handle(e);
    }
  }
}
