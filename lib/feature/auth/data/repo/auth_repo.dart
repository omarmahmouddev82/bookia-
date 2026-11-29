import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/core/services/locale/locale_helper.dart';
import 'package:bookia/core/utils/app_constants.dart';
import 'package:dio/dio.dart';

class AuthRepo {
  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await DioFactory.dio?.post(
        ApiEndpoints.login,
        data: {"email": email, "password": password},
      );
      if (response?.statusCode == 200) {
        String? token = response?.data["data"]?["token"]?.toString();
        if (token == null || token.trim().isEmpty) {
          return "Login failed, token not found";
        }
        await saveToken(token);
        return null;
      } 
      else {
        return "Login failed, please try again";
      }
    } 
    catch (e) {
      return ApiErrorHandler.handle(e);
    }
  }

  static Future<String?> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await DioFactory.dio?.post(
        ApiEndpoints.register,
        data: {
          "name": username,
          "email": email,
          "password": password,
          "password_confirmation": confirmPassword,
        },
      );
      if (response?.statusCode == 200 || response?.statusCode == 201) {
        String? token = response?.data["data"]?["token"]?.toString();
        if (token == null || token.trim().isEmpty) {
          return "Register Failed, Please try again";
        }
        await saveToken(token);
        return null;
      } 
      else {
        return "Register Failed, Please try again";
      }
    } 
    on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map) {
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
      }
      return "Register Failed, Please try again";
    } catch (e) {
      return "Register Failed, Please try again";
    }
  }

  static Future<void> saveToken(String? token) async {
    if (token == null || token.trim().isEmpty) return;
    await LocaleHelper.prefs?.setString(AppConstants.userToken, token);
  }
}