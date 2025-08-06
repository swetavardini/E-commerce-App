import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/cart/cart_event.dart';
import 'package:my_app/features/shopping/presentation/bloc/product_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/product_event.dart';
import 'package:my_app/features/shopping/presentation/pages/home_page.dart';
// import 'package:my_app/features/shopping/presentation/pages/home_page.dart';
import 'package:my_app/features/shopping/presentation/pages/product_grid_view.dart';
import 'package:my_app/features/shopping/presentation/pages/wish_list_page.dart';
import '../bloc/cart/cart_bloc.dart';
import '../bloc/cart/cart_state.dart';

class MyCartPage extends StatefulWidget {
  const MyCartPage({super.key});

  @override
  State<MyCartPage> createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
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

    if (index == 0) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage()));
    } 
    else if (index == 1) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const MyCartPage()));
    } else if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const WishListPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart'),
      actions  :[ 
        IconButton(onPressed: (){
            Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MyCartPage()),
                        );

          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ],),
      
      body: BlocBuilder<CartBloc, CartState>(
  builder: (context, state) {
    if (state is CartUpdated && state.cartItems.isNotEmpty) {
      return ProductGridView(
        products: state.cartItems,
        showRemove: true,
        onRemove: (product) {
          context.read<CartBloc>().add(RemoveFromCart(product));
        },
        emptyMessage: "Your cart is empty",
      );
    } else {
      return const Center(child: Text("Your cart is empty"));
    }
  },
),

      floatingActionButton: (
         ElevatedButton(onPressed: () => showDialog(
      context: context, // this is the BuildContext
      builder: (context) => AlertDialog(
        title: const Text('Shopping'),
        content: Text('Successfully bought items '),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
            
          ),
        ],
      ),
    ), child: Text('Buy'),)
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
