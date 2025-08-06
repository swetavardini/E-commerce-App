// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:my_app/features/shopping/presentation/bloc/cart/cart_bloc.dart';
// import 'package:my_app/features/shopping/presentation/bloc/cart/cart_event.dart';
// import '../bloc/product_bloc.dart';
// import '../bloc/product_event.dart';
// import '../bloc/product_state.dart';

// class ProductWishListView extends StatelessWidget {
//   const ProductWishListView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     context.read<ProductBloc>().add(LoadProducts());

//     return BlocBuilder<ProductBloc, ProductState>(
//       builder: (context, state) {
//         if (state is ProductLoading) {
//           return const Center(child: CircularProgressIndicator());
//         } else if (state is ProductSuccess) {
//           return GridView.builder(
//             padding: const EdgeInsets.all(12),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               mainAxisSpacing: 12,
//               crossAxisSpacing: 12,
//               childAspectRatio: 0.75,
//             ),
//             // itemCount: state.products.length,
//             itemBuilder: (_, index) {
//               final product = state.products[index];
//               return Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey[900],
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Column(
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         IconButton(
//                           onPressed: () {
//                             showDialog(
//                               context: context,
//                               builder: (context) => AlertDialog(
//                                 title: const Text('Wishlist'),
//                                 content: Text('${product.title} added to the wishlist'),
//                                 actions: [
//                                   ElevatedButton(
//                                     onPressed: () {
//                                     context.read<CartBloc>().add(AddToCart(product));
//                                      Navigator.pop(context);
                                    
//                                     },child: const Text('OK'),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                           icon: const Icon(Icons.favorite_outline),
//                         ),
//                       ],
//                     ),
//                     Image.network(
//                       height: 50,
//                       product.image,
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Text(
//                         product.title,
//                         style: const TextStyle(fontSize: 16),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                     Text(
//                       "₹${product.price}",
//                       style: const TextStyle(color: Colors.greenAccent),
//                     ),
                  
                    
//                   ],
//                 ),
//               );
//             },
//           );
//         }
//         return const Center(child: Text("No products available"));
//       },
//     );
//   }
// }
