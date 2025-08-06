import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/product_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/product_event.dart';
import 'package:my_app/features/shopping/presentation/bloc/wishlist/wishlist_event.dart';
import 'package:my_app/features/shopping/presentation/pages/home_page.dart';
import 'package:my_app/features/shopping/presentation/pages/my_cart_page.dart';
import 'package:my_app/features/shopping/presentation/pages/product_grid_view.dart';
import '../bloc/wishlist/wishlist_bloc.dart';
import '../bloc/wishlist/wishlist_state.dart';

class WishListPage extends StatefulWidget {
  const WishListPage({super.key});

  @override
  State<WishListPage> createState() => _WishListPageState();
}

class _WishListPageState extends State<WishListPage> {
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
    }else if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const WishListPage()));
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text('Wishlist'),
      actions  :[ 
        IconButton(onPressed: (){
            Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                        );

          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ],),
      
      body: BlocBuilder<WishListBloc, WishlistState>(
  builder: (context, state) {
    if (state is WishListUpdated && state.wishListItems.isNotEmpty) {
      return ProductGridView(
        products: state.wishListItems,
        showRemove: true,
        onRemove: (product) {
          context.read<WishListBloc>().add(RemoveFromWishList(product));
        },
        emptyMessage: "Your wishlist is empty",
      );
    } else {
      return const Center(child: Text("Your wishlist is empty"));
    }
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

