import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_demo/data/cart_item.dart';
import 'package:flutter_bloc_demo/data/grocery_data.dart';
import 'package:flutter_bloc_demo/data/wishlist_items.dart';
import 'package:flutter_bloc_demo/features/home/model/home_products_data_model.dart';
import 'package:flutter_bloc_demo/features/home/ui/home.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialEvent>(homeInitial);
    on<ProductWishlistButtonClickedEvent>(productWishlistButtonClickedEvent);
    on<ProductCartButtonClickedEvent>(productCartButtonClickedEvent);
    on<HomeCartButtonNavigateEvent>(homeCartButtonNavigateEvent);
    on<HomeWishlistButtonNavigateEvent>(homeWishlistButtonNavigateEvent);
  }

  FutureOr<void> homeInitial(HomeInitialEvent event, Emitter<HomeState> emit) async{
    emit(HomeLoadingState());
    await Future.delayed(Duration(seconds: 3));
emit(HomeLoadedSuccessState(products: GroceryData.groceryProducts.map((e)=>ProductDataModel(
  id: e['id'] as String ?? "N/A",
   name: e['name']as String ?? 'No Name', 
   description: e['description'] as String ?? 'No Description',
    price: e['price'] as double ?? 0.0,
     imageUrl: e['image'] as String ?? 'https://via.placeholder.com/150'
     
     )).toList()
));
  }

  FutureOr<void> productWishlistButtonClickedEvent(ProductWishlistButtonClickedEvent event, Emitter<HomeState> emit) {
print("WishList Product Button");
wishlistitems.add(event.clickedProduct);
emit(HomeProductItemWishlistedActionState());
  }

  FutureOr<void> productCartButtonClickedEvent(ProductCartButtonClickedEvent event, Emitter<HomeState> emit) {
    print("Cart Product Clicked");
    cartItem.add(event.clickedProduct);
    emit(HomeProductItemAddedActionState());

  }

  FutureOr<void> homeCartButtonNavigateEvent(HomeCartButtonNavigateEvent event, Emitter<HomeState> emit) {
print("Cart Cliked");
emit(HomeNavigateToCartPageactionState());
  }

  FutureOr<void> homeWishlistButtonNavigateEvent(HomeWishlistButtonNavigateEvent event, Emitter<HomeState> emit) {
    print("Wishlist button clicked");
    emit(HomeNavigateToWishlistPageactionState());
  }


}
