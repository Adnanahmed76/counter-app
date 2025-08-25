import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_demo/data/cart_item.dart';
import 'package:flutter_bloc_demo/features/home/model/home_products_data_model.dart';
import 'package:meta/meta.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
  on<CartInitialEvent>(cartInitialEvent);
  on<CartRemoveFromCartEvent>(cartRemoveFromCartEvent);
  }

  FutureOr<void> cartInitialEvent(CartInitialEvent event, Emitter<CartState> emit) {
    emit(CartSucessState(cartItem: cartItem));
  }

  FutureOr<void> cartRemoveFromCartEvent(CartRemoveFromCartEvent event, Emitter<CartState> emit) {
    cartItem.remove(event.product);
    emit(CartItemRemovedActionState());
    emit(CartSucessState(cartItem: List.from(cartItem)));
  }
}
