part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}
class HomeInitialEvent extends HomeEvent{

}
class ProductWishlistButtonClickedEvent extends HomeEvent{
final ProductDataModel clickedProduct;


  ProductWishlistButtonClickedEvent({required this.clickedProduct});}

class ProductCartButtonClickedEvent extends HomeEvent{
  final ProductDataModel clickedProduct;

  ProductCartButtonClickedEvent({required this.clickedProduct});

}
class HomeWishlistButtonNavigateEvent extends HomeEvent{

}

class HomeCartButtonNavigateEvent extends HomeEvent{

}