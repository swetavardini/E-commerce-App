import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/cart/cart_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/cart/cart_event.dart';
// import 'package:my_app/features/shopping/presentation/bloc/wishlist/wishlist_bloc.dart';
// import 'package:my_app/features/shopping/presentation/bloc/wishlist/wishlist_event.dart';
import '../../model/product_model.dart';

// class ProductGridView extends StatelessWidget {
//   final List<ProductModel> products;
//   final void Function(ProductModel product)? onRemove;
//   final void Function(ProductModel product)? onTap;
//   final bool showRemove;
//   final String emptyMessage;

//   const ProductGridView({
//     super.key,
//     required this.products,
//     this.onRemove,
//     this.onTap,
//     this.showRemove = false,
//     this.emptyMessage = 'No products available',
//   });

//   @override
//   Widget build(BuildContext context) {
//     if (products.isEmpty) {
//       return Center(child: Text(emptyMessage));
//     }

//     return GridView.builder(
//       padding: const EdgeInsets.all(12),
//       itemCount: products.length,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         mainAxisSpacing: 12,
//         crossAxisSpacing: 12,
//         childAspectRatio: 0.75,
//       ),
//       itemBuilder: (context, index) {
//         final product = products[index];

//         return Container(
//           decoration: BoxDecoration(
//             color: Colors.grey[900],
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Stack(
//                 children: [
//                   ClipRRect(
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(16),
//                       topRight: Radius.circular(16),
//                     ),
//                     child: GestureDetector(
//                       onTap: () => onTap?.call(product),
//                       child: Image.network(
//                         product.image,
//                         height: 120,
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) =>
//                             const SizedBox(
//                                 height: 120,
//                                 child: Center(child: Text("Image not found"))),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 8,
//                     left: 8,
//                     child: IconButton(
//                       icon: const Icon(Icons.favorite_border),
//                       color: Colors.white,
//                       onPressed: () {
//                         // Add to wishlist logic (optional callback can be added)
//                       },
//                     ),
//                   ),
//                   if (showRemove)
//                     Positioned(
//                       top: 8,
//                       right: 8,
//                       child: IconButton(
//                         onPressed: () => onRemove?.call(product),
//                         icon: const Icon(Icons.delete_outline),
//                         color: Colors.white,
//                       ),
//                     ),
//                 ],
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text(
//                   product.title,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(fontSize: 14, color: Colors.white),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: Text(
//                   "₹${product.price}",
//                   style: const TextStyle(
//                     color: Colors.greenAccent,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               const Spacer(),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     ElevatedButton(
//                       onPressed: () {
//                         // Add to cart logic
//                       },
//                       style: ElevatedButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 8, vertical: 4),
//                       ),
//                       child: const Text("Add", style: TextStyle(fontSize: 12)),
//                     ),
//                     ElevatedButton(
//                       onPressed: () {
//                         // Buy now logic
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.greenAccent,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 8, vertical: 4),
//                       ),
//                       child: const Text("Buy",
//                           style:
//                               TextStyle(fontSize: 12, color: Colors.black)),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 4),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }


class ProductGridView extends StatelessWidget {
  final List<ProductModel> products;
  final void Function(ProductModel product)? onRemove;
  final void Function(ProductModel product)? onTap;
  final bool showRemove;
  final String emptyMessage;

  const ProductGridView({
    super.key,
    required this.products,
    this.onRemove,
    this.onTap,
    this.showRemove = false,
    this.emptyMessage = 'No products available',
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return Center(child: Text(emptyMessage));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              if (showRemove)
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () => onRemove?.call(product),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
              Expanded(
                child: GestureDetector(
                  onTap: () => onTap?.call(product),
                  child: Image.network(
                    product.image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              
              // IconButton(
              //             onPressed: () {
              //               showDialog(
              //                 context: context,
              //                 builder: (context) => AlertDialog(
              //                   title: const Text('Wishlist'),
              //                   content: Text('${product.title} added to the wishlist'),
              //                   actions: [
              //                     ElevatedButton(
              //                       onPressed: () {
              //                       context.read<WishListBloc>().add(AddToWishList(product));
              //                        Navigator.pop(context);
                                    
              //                       },child: const Text('OK'),
              //                     ),
              //                   ],
              //                 ),
              //               );
              //             },
              //             icon: const Icon(Icons.favorite_outline),
              //           ),
                        Image.network(
                      height: 50,
                      product.image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    // const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  // style: const TextStyle(fontSize: 16),
                ),
              ),
                    const SizedBox(height: 10,),

              Text(
                "₹${product.price}",
                style: const TextStyle(color: Colors.greenAccent),
              ),
                    const SizedBox(height: 10,),

              IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Cart'),
                                content: Text('${product.title} added to the cart'),
                                actions: [
                                  ElevatedButton(
                                    onPressed: () {
                                    context.read<CartBloc>().add(AddToCart(product));
                                     Navigator.pop(context);
                                    
                                    },child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          },
                          icon: const Icon(Icons.shopping_cart),
                        ),
              
            ],
          ),
        );
      },
    );
  }
}

// import 'package:flutter/material.dart';
// import '../../model/product_model.dart';

// class ProductGridView extends StatelessWidget {
//   final List<ProductModel> products;
//   final void Function(ProductModel product)? onRemove;
//   final void Function(ProductModel product)? onTap;
//   final bool showRemove;
//   final String emptyMessage;

//   const ProductGridView({
//     super.key,
//     required this.products,
//     this.onRemove,
//     this.onTap,
//     this.showRemove = false,
//     this.emptyMessage = 'No products available',
//   });

//   @override
//   Widget build(BuildContext context) {
//     if (products.isEmpty) {
//       return Center(child: Text(emptyMessage));
//     }

//     return GridView.builder(
//       padding: const EdgeInsets.all(12),
//       itemCount: products.length,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         mainAxisSpacing: 12,
//         crossAxisSpacing: 12,
//         childAspectRatio: 0.75,
//       ),
//       itemBuilder: (context, index) {
//         final product = products[index];
//         return Container(
//           decoration: BoxDecoration(
//             color: Colors.grey[900],
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Column(
//             children: [
//               if (showRemove)
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     IconButton(
//                       onPressed: () => onRemove?.call(product),
//                       icon: const Icon(Icons.delete_outline),
//                     ),
//                   ],
//                 ),
//               Expanded(
//                 child: GestureDetector(
//                   onTap: () => onTap?.call(product),
//                   child: Image.network(
//                     product.image,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text(
//                   product.title,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(fontSize: 16),
//                 ),
//               ),
//               Text(
//                 "₹${product.price}",
//                 style: const TextStyle(color: Colors.greenAccent),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../model/product_model.dart';

// class ProductGridView extends StatelessWidget {
//   final List<ProductModel> products;

//   const ProductGridView({super.key, required this.products});

//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       padding: const EdgeInsets.all(8),
//       itemCount: products.length,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         childAspectRatio: 0.75,
//         crossAxisSpacing: 10,
//         mainAxisSpacing: 10,
//       ),
//       itemBuilder: (context, index) {
//         final product = products[index];
//         return Card(
//           elevation: 3,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Expanded(
//                 child: Image.network(
//                   product.image,
//                   fit: BoxFit.contain,
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: Text(
//                   product.title,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//               Text("\$${product.price.toStringAsFixed(2)}"),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
