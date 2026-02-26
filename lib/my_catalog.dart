import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sample/cart.dart';
import 'package:sample/model/item.dart';
import 'package:sample/my_drawer.dart';
import 'package:sample/provider/shopping_cart.dart';

class MyCatalog extends StatefulWidget {
  const MyCatalog({super.key});

  @override
  State<MyCatalog> createState() => _MyCatalogState();
}

class _MyCatalogState extends State<MyCatalog> {

  List<Item> items = [
    Item("Zhonya's", 3400, 10),
    Item("RFC", 2800, 10),
    Item("IE", 3800, 10),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: Text("My Catalog"),),
      body: items.length == 0 ? Center(child: Text("No items yet"),) :
      ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(items[i].name),
            leading: Icon(Icons.shop),
            trailing: Icon(Icons.shopping_cart),
            onTap: () {
              context.read<ShoppingCart>().addItem(items[i]);
              print("Added ${items[i].name} to cart.");
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.pushNamed(context, "/cart");
      },
      child: Icon(Icons.shopping_cart_checkout),
      ),
    );
  }
}