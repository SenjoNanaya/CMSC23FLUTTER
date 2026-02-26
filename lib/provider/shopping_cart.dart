import 'package:flutter/material.dart';
import 'package:sample/model/item.dart';

class ShoppingCart with ChangeNotifier{
  List<Item> _items = [
    Item("A", 500, 10),
    Item("B", 500, 10),
    Item("C", 500, 10),
    Item("D", 500, 10),
  ];
  get items => _items;

  void addItem(Item item) {
    _items.add(item);
    
    notifyListeners();
  }

  void removeItem(int i) {
    _items.removeAt(i);
    notifyListeners();
  }

  void clearAll() {
    _items.clear();
    notifyListeners();
  }

}