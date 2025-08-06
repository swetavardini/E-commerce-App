import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../model/product_model.dart';
import 'product_event.dart';
import 'product_state.dart';

// class ProductBloc extends Bloc<ProductEvent, ProductState> {
//   ProductBloc() : super(ProductInitial()) {
//     on<LoadProducts>((event, emit) async {
//       emit(ProductLoading());

//       try {
//         final response = await Dio().get('https://fakestoreapi.com/products');

//         final List<ProductModel> products = (response.data as List<dynamic>)
//             .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
//             .toList();

//         emit(ProductSuccess(products));
//       } catch (e) {
//         emit(ProductFailure("Failed to load products: ${e.toString()}"));
//       }
//     });
//   }
// }

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInitial()) {
    on<LoadProducts>((event, emit) async {
      emit(ProductLoading());

      try {
        final response = await Dio().get('https://fakestoreapi.com/products');

        final List<ProductModel> products = (response.data as List<dynamic>)
            .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
            .toList();

        emit(ProductSuccess(products));
      } catch (e) {
        emit(ProductFailure("Failed to load products: ${e.toString()}"));
      }
    });
  }
}

