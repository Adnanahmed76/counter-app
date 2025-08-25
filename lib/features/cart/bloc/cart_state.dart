part of 'cart_bloc.dart';

@immutable
sealed class CartState {}
abstract class CartActionState extends CartState{}
final class CartInitial extends CartState {}

class CartSucessState extends CartState{
final List<ProductDataModel> cartItem;

  CartSucessState({required this.cartItem});

}


class CartItemRemovedActionState extends CartActionState{
  
}