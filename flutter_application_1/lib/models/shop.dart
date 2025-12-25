import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/clothes.dart';
import 'package:flutter_application_1/models/cart_item.dart';

class Shop extends ChangeNotifier {
  
  final List<Clothes> _shopClothes = [
   
    Clothes(
      id: '1',
      name: 'Black T-Shirt',
      color: 'Black',
      price: 75.00,
      imagePath: 'assets/T-1.jpg',
    ),
    Clothes(
      id: '2',
      name: 'Gray T-Shirt',
      color: 'Gray',
      price: 75.00,
      imagePath: 'assets/T-2.png',
    ),
    Clothes(
      id: '3',
      name: 'White T-Shirt',
      color: 'White',
      price: 75.00,
      imagePath: 'assets/T-3.png',
    ),
    Clothes(
      id: '4',
      name: 'Blue T-Shirt',
      color: 'Blue',
      price: 75.00,
      imagePath: 'assets/T-4.png',
    ),
    Clothes(
      id: '5',
      name: 'Light Green T-Shirt',
      color: 'Light Green',
      price: 75.00,
      imagePath: 'assets/T-5.L.png', 
    ),
    Clothes(
      id: '6',
      name: 'Dark T-Shirt',
      color: 'Dark Blue',
      price: 75.00,
      imagePath: 'assets/T-5D.png', 
    ),
   
    Clothes(
      id: '7',
      name: 'RINGS',
      color: 'Black',
      price: 130.00, // 130 dt
      imagePath: 'assets/gp1.png',
    ),
    Clothes(
      id: '8',
      name: 'PARALETS',
      color: 'Wood',
      price: 140.00, // 140 dt
      imagePath: 'assets/gp2.png',
    ),
    Clothes(
      id: '9',
      name: 'ARMS ASSETENTS',
      color: 'Gray',
      price: 70.00, // 70 dt
      imagePath: 'assets/gp3.png',
    ),
    Clothes(
      id: '10',
      name: 'WEIGHTED VEST',
      color: 'Black',
      price: 200.00, // 200 dt
      imagePath: 'assets/gp4.png',
    ),
    Clothes(
      id: '11',
      name: 'ASSESTENS BAND',
      color: 'Red/Black',
      price: 60.00, // 60 dt
      imagePath: 'assets/gp5.png',
    ),
    Clothes(
      id: '12',
      name: 'WEIGHTS HOLDER',
      color: 'Black',
      price: 70.00, // 70 dt
      imagePath: 'assets/gp6.png',
    ),
  ];


  final List<CartItem> _cart = [];

  

  
  List<Clothes> get shopClothes => _shopClothes;
  
  
  List<Clothes> get clothes => 
    _shopClothes.where((item) => int.parse(item.id) <= 6).toList();

  
  List<Clothes> get equipment => 
    _shopClothes.where((item) => int.parse(item.id) > 6).toList();

  
  List<CartItem> get cart => _cart;

  
  int get totalItemsInCart {
    int total = 0;
    for (var item in _cart) {
      total += item.quantity;
    }
    return total;
  }
  
  
  double get cartTotal {
    double total = 0;
    for (var item in _cart) {
      total += item.subtotal;
    }
    return total;
  }


  
  void addToCart(Clothes clothes) {
    
    var existingItem = _cart.firstWhere(
      (item) => item.clothes.id == clothes.id,
      orElse: () => CartItem(clothes: clothes, quantity: 0),
    );

    if (existingItem.quantity > 0) {
      
      existingItem.quantity++;
    } else {
      
      _cart.add(CartItem(clothes: clothes));
    }
    
    
    notifyListeners();
  }

 
  void removeFromCart(CartItem item) {
    _cart.remove(item);
    notifyListeners();
  }

  
  void incrementItemQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  
  void decrementItemQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeFromCart(item); 
    }
    notifyListeners();
  }
  void clearCart() {
    _cart.clear(); 
    notifyListeners(); 
  }
}