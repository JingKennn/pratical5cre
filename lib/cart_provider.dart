import 'package:flutter/material.dart';
import 'item.dart';

class CartProvider extends ChangeNotifier{
  final List<Item> itemList =[];

  void add(item){
    itemList.add(item);
    notifyListeners();
  }

  void remove (item){
    itemList.remove(item);
    notifyListeners();
  }
}