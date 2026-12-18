import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:bookia/feature/profile/data/models/profile_response_model.dart';
import 'package:bookia/feature/profile/data/repo/profile_repo.dart';
import 'package:flutter/foundation.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  // current user data
  ProfileData? profile;

  Future<void> getProfileData() async {
    emit(GetProfileLoading());
    try {
      final response = await ProfileRepo.getProfileData();

      if (isClosed) return;

      if (response != null) {
        profile = response;
        emit(GetProfileSucsess(response));
      } else {
        emit(GetProfileError());
      }
    } catch (e, stackTrace) {
      debugPrint('PROFILE CUBIT ERROR: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!isClosed) {
        emit(GetProfileError());
      }
    }
  }

  Future<void> updateProfile({
    required String name,
    required String phone,
    required String city,
    required String address,
    File? image,
  }) async {
    emit(UpdateProfileLoading());
    final (data, error) = await ProfileRepo.updateProfile(
      name: name,
      phone: phone,
      city: city,
      address: address,
      image: image,
    );
    if (isClosed) return;
    if (data != null) {
      profile = data;
      emit(UpdateProfileSuccess());
      // refresh profile screen
      emit(GetProfileSucsess(data));
    } else {
      emit(UpdateProfileError(error ?? "Something went wrong"));
    }
  }
}
