import 'package:bloc/bloc.dart';

class CounterCubit extends Cubit<int>{
 CounterCubit():super(0);


 void Increment(){
  print("Before $state");
  emit(state+1);
  print("After $state");
 }

 void Decrement(){
  if(state==0){
    return;
  }
  print("Before $state");

  emit(state-1);
  print("After $state");

 }


}