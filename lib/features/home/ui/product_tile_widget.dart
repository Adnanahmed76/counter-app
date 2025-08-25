import 'package:flutter/material.dart';
import 'package:flutter_bloc_demo/features/home/bloc/home_bloc.dart';
import 'package:flutter_bloc_demo/features/home/model/home_products_data_model.dart';
class ProductTileWidget extends StatelessWidget {
  final ProductDataModel productDataModel;
  final HomeBloc homebloc;
   ProductTileWidget({super.key,required this.productDataModel, required this.homebloc});

  @override
  Widget build(BuildContext context) {
    HomeBloc homeBloc=HomeBloc();
    return Container(

      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding:const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black
        ),
        borderRadius: BorderRadius.circular(
          20
        )
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(productDataModel.id),
          Container(
height: 200,
width: double.infinity,
decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(20),
  image: DecorationImage
  
  (
    fit: BoxFit.cover,
    image: NetworkImage(productDataModel.imageUrl))
),
          ),
         const SizedBox(height: 5,),
          Text(productDataModel.name,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          Text(productDataModel.description,style: TextStyle(fontSize: 18,),),
           const SizedBox(height: 5,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
 Text("\$ "+productDataModel.price.toString(),style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
 Row(
  children: [
      IconButton(onPressed: (){
homebloc.add(ProductCartButtonClickedEvent(
  clickedProduct: productDataModel
));
              }, icon: Icon(Icons.shopping_bag)),
              IconButton(onPressed: (){
homebloc.add(ProductWishlistButtonClickedEvent(
  clickedProduct: productDataModel
));
              }, icon: Icon(Icons.favorite_border))
  ],
 )
            ],
            ),
         
        ],
      ),
    );
  }
}