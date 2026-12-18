import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:dio/dio.dart';

class ContactUsRepo {
  // send support message
  static Future<String?> sendMessage({
    required String name,
    required String email,
    required String subject,
    required String message,
  }) async {
    try {
      final response = await DioFactory.dio!.post(
        ApiEndpoints.contactUs,
        data: {
          "name": name,
          "email": email,
          "subject": subject,
          "message": message,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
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
