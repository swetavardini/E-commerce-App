import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/shopping/model/product_model.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';


class WishListBloc extends Bloc<WishListEvent, WishlistState> {
  final List<ProductModel> _wishListItems = [];

  WishListBloc() : super(WishListInitial()) {
    on<AddToWishList>((event, emit) {
      _wishListItems.add(event.product);
      emit(WishListUpdated(List.from(_wishListItems)));
    });

    on<RemoveFromWishList>((event, emit) {
      _wishListItems.remove(event.product);
      emit(WishListUpdated(List.from(_wishListItems)));
    });

    on<ClearCart>((event, emit) {
      _wishListItems.clear();
      emit(WishListUpdated(List.from(_wishListItems)));
    });
  }
}