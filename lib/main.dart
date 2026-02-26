import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sample/cart.dart';
import 'package:sample/my_catalog.dart';
import 'package:sample/provider/shopping_cart.dart';

void main() {
  // runApp(const MyApp());
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: 
        (context) => ShoppingCart(),
      ),
    ],
    child: MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // CAN NOT USE HOME WITH INITIAL ROUTE
      // home: MyCatalog()      
      initialRoute: "/",
      routes: {
        "/": (context) => MyCatalog(),
        "/cart": (context) => Cart(),
      },
    );
  }
}