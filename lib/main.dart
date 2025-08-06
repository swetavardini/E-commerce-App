
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/cart/cart_bloc.dart';
import 'package:my_app/features/shopping/presentation/bloc/wishlist/wishlist_bloc.dart';
import 'features/shopping/presentation/bloc/auth_bloc.dart';
import 'features/shopping/presentation/bloc/product_bloc.dart';
import 'features/shopping/presentation/pages/login_page.dart';
import 'features/shopping/presentation/pages/home_page.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductBloc()),
        BlocProvider(create: (_) => CartBloc()),
        BlocProvider(create: (_) => WishListBloc()),

      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => ProductBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E-Commerce App',
        theme: ThemeData.dark(),
        home: const LoginPage(),
        routes: {
          '/home': (_) => const HomePage(),
        },
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:my_app/features/shopping/presentation/pages/login_page.dart';
// import 'features/shopping/presentation/bloc/product_bloc.dart';
// // import 'features/shopping/presentation/pages/home_page.dart';

// void main() {
//   runApp(
//     BlocProvider(
//       create: (_) => ProductBloc(),
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Shopping App',
//       theme: ThemeData(
//         primarySwatch: Colors.green,
//       ),
//       home: const LoginPage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
