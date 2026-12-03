import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/feature/wishlist/data/models/wishlist_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class WishlistRepo {
  static Future<WishlistData?> getWishlist() async {
    try {
      final response = await DioFactory.dio?.get(ApiEndpoints.wishlist);

      debugPrint('Wishlist Status: ${response?.statusCode}');
      debugPrint('Wishlist Response: ${response?.data}');

      if (response?.statusCode == 200 || response?.statusCode == 201) {
        final wishlistResponse = WishlistModel.fromJson(
          Map<String, dynamic>.from(response!.data),
        );
        return wishlistResponse.data;
      }
      return null;
    } 
    on DioException catch (e) {
      debugPrint('Get Wishlist Error: ${e.response?.data}');
      return null;
    } 
    catch (e) {
      debugPrint('Get Wishlist Unknown Error: $e');
      return null;
    }
  }

  static Future<bool> addToWishlist(int productId) async {
    try {
      final response = await DioFactory.dio?.post(
        ApiEndpoints.addToWishlist,
        data: {'product_id': productId},
      );
      debugPrint('Add Wishlist Status: ${response?.statusCode}');
      debugPrint('Add Wishlist Response: ${response?.data}');
      return response?.statusCode == 200 || response?.statusCode == 201;
    } 
    on DioException catch (e) {
      debugPrint('Add Wishlist Error: ${e.response?.data}');
      return false;
    } 
    catch (e) {
      debugPrint('Add Wishlist Unknown Error: $e');
      return false;
    }
  }

  static Future<bool> removeFromWishlist(int productId) async {
    try {
      final response = await DioFactory.dio?.post(
        ApiEndpoints.removeFromWishlist,
        data: {'product_id': productId},
      );

      debugPrint('Remove Wishlist Status: ${response?.statusCode}');
      debugPrint('Remove Wishlist Response: ${response?.data}');

      return response?.statusCode == 200 || response?.statusCode == 201;
    } 
    on DioException catch (e) {
      debugPrint('Remove Wishlist Error: ${e.response?.data}');
      return false;
    } 
    catch (e) {
      debugPrint('Remove Wishlist Unknown Error: $e');
      return false;
    }
  }
}