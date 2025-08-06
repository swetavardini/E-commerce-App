import 'package:equatable/equatable.dart';
import 'package:my_app/features/shopping/model/product_model.dart';

abstract class WishlistState extends Equatable {
  const WishlistState();

  @override
  List<Object?> get props => [];
}

class WishListInitial extends WishlistState {}

class WishListUpdated extends WishlistState {
  final List<ProductModel> wishListItems;

  const WishListUpdated(this.wishListItems);

  @override
  List<Object?> get props => [wishListItems];
}
