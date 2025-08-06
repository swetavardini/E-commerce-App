import 'package:equatable/equatable.dart';
import 'package:my_app/features/shopping/model/product_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<ProductModel> cartItems;

  const CartUpdated(this.cartItems);

  @override
  List<Object?> get props => [cartItems];
}
