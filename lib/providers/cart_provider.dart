import 'package:ecomerce_app/models/product.dart';
import 'package:flutter/material.dart';

class cartItem{
  final product Product;
  int quantity;

  cartItem({required this.Product, this.quantity = 1});
}

class cartProvider with ChangeNotifier{
  final Map<String, cartItem> _cartItems = {};
  

}

