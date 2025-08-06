// import 'package:flutter/material.dart';
// import 'package:my_app/features/shopping/presentation/pages/my_cart_page.dart';
// import 'package:my_app/features/shopping/presentation/pages/product_grid_view.dart';
// import 'package:my_app/features/shopping/presentation/pages/wish_list_page.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   final List<Widget> _pages = [
//     // const ProductGridView(products: state.products),
//     const ProductGridView(products:   ),
//     const MyCartPage(),
//     const WishListPage(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Products"),
//         actions: [
          
//           IconButton(onPressed: (){
//             Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => MyCartPage()),
//                         );

//           },
//            icon: const Icon(Icons.arrow_forward_ios)),
        
//         ],
//       ),
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         selectedItemColor: Colors.greenAccent,
//         unselectedItemColor: Colors.grey,
//         currentIndex: _selectedIndex,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: "Home",
          
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart),
//             label: "My Cart",
//           ),

//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite_outline),
//             label: "Wishlist",
          
//           ),
//         ],
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../bloc/product_bloc.dart';
// import '../bloc/product_event.dart';
// import '../bloc/product_state.dart';
// import 'package:my_app/features/shopping/presentation/pages/my_cart_page.dart';
// import 'package:my_app/features/shopping/presentation/pages/wish_list_page.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     context.read<ProductBloc>().add(LoadProducts());

//     return Scaffold(
//       appBar: AppBar(title: const Text("Products")),
//       body: BlocBuilder<ProductBloc, ProductState>(
//         builder: (context, state) {
//           if (state is ProductLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is ProductSuccess) {
//             return GridView.builder(
//               padding: const EdgeInsets.all(12),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 12,
//                 childAspectRatio: 0.75,
//               ),
//               itemCount: state.products.length,
//               itemBuilder: (_, index) {
//                 final product = state.products[index];
//                 return Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[900],
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Column(
//                     children: [
//                       Image.network(product.image, height: 100),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Text(product.title, style: const TextStyle(fontSize: 16)),
//                       ),
//                       Text("₹${product.price}", style: const TextStyle(color: Colors.greenAccent)),
//                     ],
//                   ),
//                 );
//               },
//             );
//           }
//           return const Center(child: Text("No products"));
//         },
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         selectedItemColor: Colors.greenAccent,
//         unselectedItemColor: Colors.grey,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home,), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//         ],
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:my_app/features/shopping/presentation/bloc/product_bloc.dart';
// import 'package:my_app/features/shopping/presentation/bloc/product_state.dart';
// import 'package:my_app/features/shopping/presentation/pages/my_cart_page.dart';
// import 'package:my_app/features/shopping/presentation/pages/wish_list_page.dart';
// import 'package:my_app/features/shopping/presentation/pages/product_grid_view.dart'; // Adjust path as needed

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   Widget _getSelectedPage(int index) {
//     switch (index) {
//       case 0:
//         return BlocBuilder<ProductBloc, ProductState>(
//           builder: (context, state) {
//             if (state is ProductLoading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (state is ProductSuccess) {
//               return ProductGridView(products: state.products);
//             } else if (state is ProductFailure) {
//               return Center(child: Text(state.message));
//             } else {
//               return const Center(child: Text('No products found'));
//             }
//           },
//         );
//       case 1:
//         return const MyCartPage();
//       case 2:
//         return const WishListPage();
//       default:
//         return const Center(child: Text('Page not found'));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("E-Commerce App"),
//         backgroundColor: Colors.black,
//         foregroundColor: Colors.white,
//       ),
//       body: _getSelectedPage(_selectedIndex),
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         selectedItemColor: Colors.greenAccent,
//         unselectedItemColor: Colors.grey,
//         currentIndex: _selectedIndex,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: "Home",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart),
//             label: "My Cart",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite_outline),
//             label: "Wishlist",
//           ),
//         ],
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../bloc/product_bloc.dart';
// import '../bloc/product_state.dart';
// import '../bloc/product_event.dart';
// import 'product_grid_view.dart';
// import 'my_cart_page.dart';
// import 'wish_list_page.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     context.read<ProductBloc>().add(LoadProducts());
//   }

//   Widget _getSelectedPage(int index) {
//     switch (index) {
//       case 0:
//         return BlocBuilder<ProductBloc, ProductState>(
//           builder: (context, state) {
//             if (state is ProductLoading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (state is ProductSuccess) {
//               return ProductGridView(products: state.products);
//             } else if (state is ProductFailure) {
//               return Center(child: Text(state.message));
//             } else {
//               return const Center(child: Text('No products found'));
//             }
//           },
//         );
//       case 1:
//         return const MyCartPage();
//       case 2:
//         return const WishListPage();
//       default:
//         return const Center(child: Text('Page not found'));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("E-Commerce App"),
//         backgroundColor: Colors.black,
//         foregroundColor: Colors.white,
//       ),
//       body: _getSelectedPage(_selectedIndex),
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         selectedItemColor: Colors.greenAccent,
//         unselectedItemColor: Colors.grey,
//         currentIndex: _selectedIndex,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: "Home",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart),
//             label: "My Cart",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite_outline),
//             label: "Wishlist",
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/cart/cart_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/cart/cart_event.dart';
import 'package:my_app/features/shopping/presentation/bloc/product_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/product_event.dart';
import 'package:my_app/features/shopping/presentation/bloc/product_state.dart';
import 'package:my_app/features/shopping/presentation/bloc/wishlist/wishlist_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/wishlist/wishlist_event.dart';
import 'package:my_app/features/shopping/presentation/pages/my_cart_page.dart';
import 'package:my_app/features/shopping/presentation/pages/wish_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(LoadProducts());
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const MyCartPage()));
    } else if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const WishListPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductSuccess) {
            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: state.products.length,
              itemBuilder: (_, index) {
                final product = state.products[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                // crossAxisAlignment: CrossAxisAlignment.end,

                      children: [ 
                        Positioned(
                         top: 8,
                         right: 8,
                         child: 
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Wishlist'),
                                content: Text('${product.title} added to the wishlist'),
                                actions: [
                                  ElevatedButton(
                                    onPressed: () {
                                    context.read<WishListBloc>().add(AddToWishList(product));
                                     Navigator.pop(context);
                                    
                                    },child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          },
                          alignment: Alignment.topRight,
                          icon: const Icon(Icons.favorite_outline),
                          tooltip: 'favourite',
                        ),
                        ),
                      ],
                      ),
                        // const SizedBox(height: 10,),
                        Image.network(
                      height: 50,
                      product.image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                        const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16),
                ),

              ),
                        const SizedBox(height: 10,),
              Text(
                "₹${product.price}",
                style: const TextStyle(color: Colors.greenAccent),
              ),
                        const SizedBox(height: 10,),

                     Row(
                      children: [
                        Positioned(
                          bottom: 8,
                          right: 8,
                            child: 
                        ElevatedButton(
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
                          
                          child: Text('Add to cart'),
                        ),
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Buy now'),
                                content: Text(' You bought ${product.title} for ${product.price}'),
                                actions: [
                                  ElevatedButton(
                                    onPressed: () {
                                    
                                    },child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          },
                          
                          child: Text('Buy now'),
                        ),
                     ],

                      ),
                      
                    ],

                  ),
                );
              },
            );
          }
          return const Center(child: Text("No products"));
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.greenAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Wishlist"),
        ],
      ),
    );
  }
}
// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     context.read<ProductBloc>().add(LoadProducts());
//   }

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });

//     if (index == 1) {
//       Navigator.push(context, MaterialPageRoute(builder: (_) => const MyCartPage()));
//     } else if (index == 2) {
//       Navigator.push(context, MaterialPageRoute(builder: (_) => const WishListPage()));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Products")),
//       body: BlocBuilder<ProductBloc, ProductState>(
//         builder: (context, state) {
//           if (state is ProductLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is ProductSuccess) {
//             return GridView.builder(
//               padding: const EdgeInsets.all(12),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 12,
//                 childAspectRatio: 0.75,
//               ),
//               itemCount: state.products.length,
//               itemBuilder: (_, index) {
//                 final product = state.products[index];
//                 return Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[900],
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Column(
//                     children: [
//                       Image.network(product.image, height: 100),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Text(product.title, style: const TextStyle(fontSize: 16)),
//                       ),
//                       Text("₹${product.price}", style: const TextStyle(color: Colors.greenAccent)),
//                     ],
//                   ),
//                 );
//               },
//             );
//           }
//           return const Center(child: Text("No products"));
//         },
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         backgroundColor: Colors.black,
//         selectedItemColor: Colors.greenAccent,
//         unselectedItemColor: Colors.grey,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
//           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Wishlist"),
//         ],
//       ),
//     );
//   }
// }
