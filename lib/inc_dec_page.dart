import 'package:counter/bloc/counter_bloc.dart';
import 'package:counter/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IncDecPage extends StatelessWidget {
  const IncDecPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counterBloc=BlocProvider.of<CounterBloc>(context);
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
                  FloatingActionButton(
                onPressed: () {
                  counterBloc.add(CounterIncrement());
                 
                },
                tooltip: 'Increment',
                heroTag: null,
                child: const Icon(Icons.add),
              ),
              SizedBox(height: 10,),
              FloatingActionButton(onPressed: (){
counterBloc.add(CounterDecrement());
              },
              tooltip: "Decrement",
              heroTag: null,
              child: const Icon(Icons.minimize),
              )
        ],
      ),
    );
  }
}