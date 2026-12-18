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
      return _serverMessage(e) ?? ApiErrorHandler.handle(e);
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
      return _serverMessage(e) ?? ApiErrorHandler.handle(e);
    } catch (e) {
      return ApiErrorHandler.handle(e);
    }
  }

  // server error message
  static String? _serverMessage(DioException e) {
    final data = e.response?.data;
    if (data is! Map) return null;
    final errors = data["errors"];
    if (errors is Map && errors.isNotEmpty) {
      final first = errors.values.first;
      if (first is List && first.isNotEmpty) {
        return first.first.toString();
      }
    }
    if (data["message"] != null) {
      return data["message"].toString();
    }
    return null;
  }
}
