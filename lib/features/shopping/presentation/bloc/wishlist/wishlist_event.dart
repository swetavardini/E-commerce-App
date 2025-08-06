import 'package:equatable/equatable.dart';
import 'package:my_app/features/shopping/model/product_model.dart';

abstract class WishListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddToWishList extends WishListEvent {
  final ProductModel product;
  AddToWishList(this.product);

  @override
  List<Object?> get props => [product];
}

class RemoveFromWishList extends WishListEvent {
  final ProductModel product;
  RemoveFromWishList(this.product);

  @override
  List<Object?> get props => [product];
}

class ClearCart extends WishListEvent {}
