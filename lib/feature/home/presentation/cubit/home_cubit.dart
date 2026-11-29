import 'package:bloc/bloc.dart';
import 'package:bookia/feature/home/data/models/books_model.dart';
import 'package:bookia/feature/home/data/models/slider_model.dart';
import 'package:bookia/feature/home/data/repo/home_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  SliderModel? sliderModels;
  getBestSellerBooks() async{
    emit(GetBestSellerLoading());
    final response = await HomeRepo.getBestSellerBooks();
    if (response is BooksModel){
      emit(GetBestSellerSuccess(response.data?.products));
    }
    else {
      emit(GetBestSellerError());
    }
  }

  // search
  search (String text) async {
    emit(SearchLoading());
    final data = await HomeRepo.search(text);
    if (data is List<Products>){
      emit(SearchSuccess(data));
    }
    else{
      emit(SearchError());
    }
  }

    // slider home
    Future<void> getSliders() async {
    if (isClosed) return;
    emit(GetSlidersLoading());
    try {
      final response = await HomeRepo.getSliders();
      if (isClosed) return;
      if (response != null && response.data?.sliders != null) {
        sliderModels = response;
        debugPrint('Slider Count: ${sliderModels!.data!.sliders!.length}');
        emit(GetSlidersSuccess(response));
      } 
      else {
        emit(GetSlidersError('Failed to load sliders.'));
      }
    } 
    catch (e, stackTrace) {
      if (isClosed) return;
      print('Slider Error: $e');
      print(stackTrace);
      emit(GetSlidersError(e.toString()));
    }
  }

  // add to cart
  addToCart(int productId) async{
    emit(AddToCartLoading());
    final response = await HomeRepo.addToCart(productId);
    if (response){
      emit(AddToCartSuccess());
    }
    else {
      emit(AddToCartError());
    }
  }
}