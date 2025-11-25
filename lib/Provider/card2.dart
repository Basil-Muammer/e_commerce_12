

import 'package:e_commerce_1/model/item.dart';
import 'package:flutter/material.dart';

class Card2 with ChangeNotifier {
  List selectedProducts = [
    
  ];
  double price = 0;

  add(Item product) {
    selectedProducts.add(product);
    price += product.price.round();

    notifyListeners();
  }

  delete(Item product) {
    selectedProducts.remove(product);
    price -= product.price.round();
    notifyListeners();
  }
}
