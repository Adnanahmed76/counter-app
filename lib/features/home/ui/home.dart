import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:flutter_bloc_demo/features/home/bloc/home_bloc.dart';
import 'package:flutter_bloc_demo/features/cart/ui/cart_page.dart';
import 'package:flutter_bloc_demo/features/home/ui/product_tile_widget.dart';
import 'package:flutter_bloc_demo/features/wishlist/ui/shopping_bag.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    homeBloc.add(HomeInitialEvent());
  }
  final HomeBloc homeBloc=HomeBloc();

  @override
  Widget build(BuildContext context) {

    
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,
      // listen will work when current is homeactionstate 
      listenWhen: (previous,current)=>current is HomeActionState,
//build will work when current is not homeaction state
      buildWhen: (previous,current)=>current is !HomeActionState,
//here we are mention aur navigator page state is state name then navigator etc
      listener: (context, state) {
       if(state is HomeNavigateToCartPageactionState){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CartPage()));
       } else if(state is HomeNavigateToWishlistPageactionState){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ShoppingBag()));
       }else if(state is HomeProductItemWishlistedActionState){
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Added Whislisted Successfully")));
       }else if(state is HomeProductItemAddedActionState){
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Added Cart Successfully")));
       }
      },
      builder: (context, state) {
        switch(state.runtimeType){
          case HomeLoadingState:
          return Scaffold(body:Center(
            child: CircularProgressIndicator(),
          ) ,);
          
          case HomeLoadedSuccessState:
          final successState=state as HomeLoadedSuccessState;

return Scaffold(
         
          appBar: AppBar(
             backgroundColor: Colors.teal,
            actions: [
              IconButton(onPressed: (){
homeBloc.add(HomeCartButtonNavigateEvent());
              }, icon: Icon(Icons.shopping_bag)),
              IconButton(onPressed: (){
homeBloc.add(HomeWishlistButtonNavigateEvent());
              }, icon: Icon(Icons.favorite_border))
            ],
            centerTitle: true, title: Text("Grocery App")),
            body: ListView.builder(
              itemCount: successState.products.length,
              itemBuilder: (context,index){
              return ProductTileWidget(
                homebloc: homeBloc,
                productDataModel: successState.products[index]);
            }),
        );
        
          case HomeErrorState:
          return Scaffold(body: Center(child: Text("Error"),));
          default:
          return SizedBox();
        }
      },
    );
  }
}
