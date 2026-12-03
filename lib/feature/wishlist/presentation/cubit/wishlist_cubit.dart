import 'package:bloc/bloc.dart';
import 'package:bookia/feature/wishlist/data/models/wishlist_model.dart';
import 'package:bookia/feature/wishlist/data/repo/wishlist_repo.dart';

import 'package:flutter/foundation.dart';

part 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(WishlistInitial());

  Future<void> getWishlist() async {
    if (isClosed) return;
    emit(WishlistLoading());
    try {
      final response = await WishlistRepo.getWishlist();
      if (isClosed) return;
      if (response != null) {
        emit(WishlistSuccess(response));
      } 
      else {
        emit(WishlistError('Failed To Load Wishlist'));
      }
    } 
    catch (e) {
      if (isClosed) return;

      debugPrint('Wishlist Error: $e');
      emit(WishlistError('Something Went Wrong'));
    }
  }

  Future<bool> addToWishlist(int productId) async {
    try {
      final success = await WishlistRepo.addToWishlist(productId);
      if (isClosed) return false;

      if (success) {
        await getWishlist();
        return true;
      }
      return false;
    } 
    catch (e) {
      debugPrint('Add Wishlist Cubit Error: $e');
      return false;
    }
  }

  Future<bool> removeFromWishlist(int productId) async {
    try {
      final success = await WishlistRepo.removeFromWishlist(productId);

      if (isClosed) return false;

      if (success) {
        await getWishlist();
        return true;
      }
      return false;
    } 
    catch (e) {
      debugPrint('Remove Wishlist Cubit Error: $e');
      return false;
    }
  }
}