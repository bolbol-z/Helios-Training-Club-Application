import 'package:flutter_application_1/models/clothes.dart';

class CartItem {
  
  final Clothes clothes;
  
  
  int quantity;

  CartItem({
    required this.clothes,
    this.quantity = 1,
  });

  
  double get subtotal => clothes.price * quantity;
}