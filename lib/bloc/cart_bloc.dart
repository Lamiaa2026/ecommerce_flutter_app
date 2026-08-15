import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoping/bloc/cart_event.dart';
import 'package:shoping/bloc/cart_state.dart';
import 'package:shoping/models/product.dart';


class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState([])) { // بنبدأ بقائمة فاضية
    
    on<AddToCartEvent>((event, emit) {
      final updatedList = List<Product>.from(state.products)..add(event.product);
      emit(CartState(updatedList));
    }); // <-- القوس ده كان ناقص

    on<RemoveFromCartEvent>((event, emit) { // <-- ده لازم يبقى برا
      final updatedList = List<Product>.from(state.products)..remove(event.product);
      emit(CartState(updatedList));
    });

  } // بنقفل الكونستركتور
}