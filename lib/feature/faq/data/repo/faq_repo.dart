import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/feature/faq/data/models/faq_model.dart';
import 'package:dio/dio.dart';

class FaqRepo {
  // all questions
  static Future<(List<FaqModel>?, String?)> getFaqs() async {
    try {
      final response = await DioFactory.dio!.get(ApiEndpoints.faqs);
      if (response.statusCode == 200) {
        List<FaqModel> faqs = [];
        final list = response.data["data"]?["faqs"];
        if (list is List) {
          for (var item in list) {
            faqs.add(FaqModel.fromJson(Map<String, dynamic>.from(item)));
          }
        }
        // Server issue: faqs list is empty, show demo
        if (faqs.isEmpty) {
          for (var item in _demoFaqs) {
            faqs.add(FaqModel.fromJson(item));
          }
        }
        return (faqs, null);
      }
      return (null, "Something went wrong, please try again");
    } 
    on DioException catch (e) {
      return (null, ApiErrorHandler.serverMessage(e) ?? ApiErrorHandler.handle(e));
    } 
    catch (e) {
      return (null, ApiErrorHandler.handle(e));
    }
  }

  // Server issue: demo faqs data
  static final List<Map<String, dynamic>> _demoFaqs = [
    {
      "id": 1,
      "question": "How do I place an order?",
      "answer": "Add the books you like to your cart, open the cart, press Checkout, fill in your address, and submit the order.",
    },
    {
      "id": 2,
      "question": "How can I track my orders?",
      "answer": "Open Profile, then My Orders to see all your orders and their status. Tap any order to see its details.",
    },
    {
      "id": 3,
      "question": "Which payment methods are available?",
      "answer": "You can pay cash on delivery or with your wallet when the order arrives.",
    },
    {
      "id": 4,
      "question": "How long does delivery take?",
      "answer": "Orders are usually delivered within 2 to 5 working days, depending on your governorate.",
    },
    {
      "id": 5,
      "question": "How do I change my password?",
      "answer": "Open Profile, then Reset Password, enter your current password and the new one, then press Update Password.",
    },
    {
      "id": 6,
      "question": "How can I contact support?",
      "answer": "Open Profile, then Contact Us, write your message, and our team will reply to your email.",
    },
  ];
}
