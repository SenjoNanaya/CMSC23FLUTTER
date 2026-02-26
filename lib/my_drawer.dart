import 'package:flutter/material.dart';

class MyDrawer extends StatefulWidget{
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {

  List<List<String>> routes = [
    ["/", "My Catalog"],
    ["/cart", "Cart"],
  ];

  @override
  Widget build (BuildContext context) {
    return Drawer(
      child: ListView.builder(
        itemCount: routes.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(routes[i][1]),
            onTap: () {
              Navigator.pushNamed(context, routes[i][0]);
            },
          );
        },
      )
    );
  }
}