import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/feature/home/data/models/books_model.dart';
import 'package:bookia/feature/home/data/models/slider_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';


class HomeRepo {
  // book model
  static Future<BooksModel?> getBestSellerBooks() async{
    try{
      final response = await DioFactory.dio?.get (ApiEndpoints.bestSeller);
      if (response?.statusCode == 200){
        BooksModel books = BooksModel.fromJson(response?.data);
        return books;
      }
      else {
        return null;
      }
    }
    catch(error){
      return null;
    }
  }

  // search
  static Future<List<Products?>?> search (String text) async{
    try{
      final response = await DioFactory.dio?.get(
        ApiEndpoints.search,
        queryParameters: {
          "name": text
        }
      );
      if (response?.statusCode==200) {
        BooksModel booksModel = BooksModel.fromJson(response?.data);
        return booksModel.data?.products;
      }
      else {
        return null;
      }
    }
    catch(error){
      return null;
    }
  }

  // slider home
  static Future<SliderModel?> getSliders() async {
  final response = await DioFactory.dio!.get(ApiEndpoints.sliders);
  return SliderModel.fromJson(response.data);
}

  // cart product 
  static Future<bool> addToCart (int productId) async{
    try{
      final response = await DioFactory.dio?.post(
        ApiEndpoints.addToCart,
        data: {
          "product_id" : productId
        }
      );
      if (response?.statusCode == 201){
        return true;
      }
      else{
        return false;
      }
    }
    catch(e){
      return false;
    }
  }

    // error handling
    static Future<SliderModel?> getSlider() async {
    try {
      final response = await DioFactory.dio?.get(ApiEndpoints.sliders);

      debugPrint('Slider Status: ${response?.statusCode}');
      debugPrint('Slider Response: ${response?.data}');

      if (response?.statusCode == 200 && response?.data != null) {
        return SliderModel.fromJson(Map<String, dynamic>.from(response!.data));
      }
      return null;
    } 
    on DioException catch (e) {
      debugPrint('Slider Error: $e');
      throw ApiErrorHandler.handleDioException(e);
    } 
    catch (e, stackTrace) {
      debugPrint('Slider Error: $e');
      print(stackTrace);
      throw Exception('Something went wrong. Please try again.');
    }
  }
}