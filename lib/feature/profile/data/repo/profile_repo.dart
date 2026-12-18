import 'dart:io';

import 'package:bookia/core/networking/api_endpoints.dart';
import 'package:bookia/core/networking/api_error_handling.dart';
import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/feature/profile/data/models/profile_response_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ProfileRepo {
  static Future<ProfileData?> getProfileData() async {
    try {
      final response = await DioFactory.dio!
          .get(ApiEndpoints.profile)
          .timeout(const Duration(seconds: 15));

      debugPrint('Profile Status: ${response.statusCode}');
      debugPrint('Profile Response: ${response.data}');

      if (response.statusCode == 200) {
        final profileResponse = ProfileResponseModel.fromJson(
          Map<String, dynamic>.from(response.data),
        );
        return profileResponse.data;
      }
      return null;
    } catch (e, stackTrace) {
      debugPrint('Profile Api Error: $e');
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  // update user data
  static Future<(ProfileData?, String?)> updateProfile({
    required String name,
    required String phone,
    required String city,
    required String address,
    File? image,
  }) async {
    try {
      final formData = FormData.fromMap({
        "name": name,
        "phone": phone,
        "city": city,
        "address": address,
        if (image != null) "image": await MultipartFile.fromFile(image.path),
      });
      final response = await DioFactory.dio!.post(
        ApiEndpoints.updateProfile,
        data: formData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final profile = ProfileResponseModel.fromJson(
          Map<String, dynamic>.from(response.data),
        );
        return (profile.data, null);
      }
      return (null, "Something went wrong, please try again");
    } on DioException catch (e) {
      return (
        null,
        ApiErrorHandler.serverMessage(e) ?? ApiErrorHandler.handle(e),
      );
    } catch (e) {
      return (null, ApiErrorHandler.handle(e));
    }
  }
}
