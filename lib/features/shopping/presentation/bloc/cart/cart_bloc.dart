import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/shopping/model/product_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';


class CartBloc extends Bloc<CartEvent, CartState> {
  final List<ProductModel> _cartItems = [];

  CartBloc() : super(CartInitial()) {
    on<AddToCart>((event, emit) {
      _cartItems.add(event.product);
      emit(CartUpdated(List.from(_cartItems)));
    });

    on<RemoveFromCart>((event, emit) {
      _cartItems.remove(event.product);
      emit(CartUpdated(List.from(_cartItems)));
    });

    on<ClearCart>((event, emit) {
      _cartItems.clear();
      emit(CartUpdated(List.from(_cartItems)));
    });
  }
}
