import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sample/model/item.dart';
import 'package:sample/provider/shopping_cart.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  List<Item> items = [
  ];

  @override
  Widget build(BuildContext context) {
    items = context.watch<ShoppingCart>().items;

    return Scaffold(
      appBar: AppBar(title: Text("My Cart"),),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(items[i].name),
            leading: Icon(Icons.shop),
            trailing: Icon(Icons.shopping_cart),
            onTap: () {
              context.read<ShoppingCart>().removeItem(i);
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.popUntil(context, ModalRoute.withName("/"));
        },
        child: Icon(Icons.shopping_cart_checkout),
      ),

      
    );
  }
}