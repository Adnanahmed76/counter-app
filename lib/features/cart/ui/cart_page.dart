import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/features/cart/bloc/cart_bloc.dart';
import 'package:flutter_bloc_demo/features/cart/ui/cart_tile_widgets.dart';
import 'package:flutter_bloc_demo/features/home/ui/product_tile_widget.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartBloc cartBloc = CartBloc();
  @override
  void initState() {
   cartBloc.add(CartInitialEvent());
   
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart Item")),
      body: BlocConsumer<CartBloc, CartState>(
        bloc: cartBloc,
        listener: (context, state) {
          if(state is CartItemRemovedActionState)
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Item Removed from cart")));
        },
        listenWhen: (previous,current)=>current is CartActionState,
        buildWhen: (previous, current) =>current is! CartActionState,
        builder: (context, state) {
          switch(state.runtimeType){
            case CartSucessState:
            final successState=state as CartSucessState;
            return ListView.builder(
              itemCount: successState.cartItem.length,
              itemBuilder: (context,index){
              return CartTileWidgets(
                cartBloc: cartBloc,
                productDataModel: successState.cartItem[index]);
            });
          }
          return Container();
        },
      ),
    );
  }
}
