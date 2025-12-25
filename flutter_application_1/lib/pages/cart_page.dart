// lib/pages/cart_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/cart_item.dart';
import 'package:flutter_application_1/models/shop.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  // دالة بناء عنصر قائمة العربة
  Widget _buildCartItem(BuildContext context, CartItem cartItem) {
    // الوصول إلى متجر Shop للتفاعل
    final shop = Provider.of<Shop>(context, listen: false);

    return ListTile(
      leading: Image.asset(
        cartItem.clothes.imagePath,
        width: 50,
        fit: BoxFit.cover,
      ),
      title: Text(cartItem.clothes.name),
      subtitle: Text('${cartItem.clothes.price.toStringAsFixed(2)} DT'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () => shop.decrementItemQuantity(cartItem),
          ),
          
          Text('${cartItem.quantity} x', style: const TextStyle(fontWeight: FontWeight.bold)),
          
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => shop.incrementItemQuantity(cartItem),
          ),
        ],
      ),
    );
  }

 
  Widget _buildOrderButton(BuildContext context, Shop shop) {
    return GestureDetector(
      onTap: () {
        
        Navigator.pop(context);
        
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Order has been sent Thank you for shoping!"), 
            backgroundColor: Colors.green
          ),
        );
        
        shop.clearCart(); 
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xFF333333),
          borderRadius: BorderRadius.circular(50),
        ),
        child: const Text(
          'ORDER NOW',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
      ),
    );
  }

  
  void _showOrderSummary(BuildContext context, Shop shop) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          content: SingleChildScrollView(
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Your order :
                  const Text(
                    'Your order :', 
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Divider(
                    color: Theme.of(context).colorScheme.inversePrimary, 
                    thickness: 1, 
                    height: 10,
                  ),
                  const SizedBox(height: 20),

                  // Your Items :
                  const Text(
                    'Your Items :', 
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
                  ),
                  const SizedBox(height: 10),

                  // قائمة العناصر
                  ...shop.cart.map((cartItem) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start, 
                        children: [
                          
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              cartItem.clothes.imagePath,
                              width: 60, 
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 10),

                          
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cartItem.clothes.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Quantity: ${cartItem.quantity}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Theme.of(context).colorScheme.inversePrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // سعر العنصر
                          Text(
                            '${(cartItem.quantity * cartItem.clothes.price).toStringAsFixed(2)} DT',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  const SizedBox(height: 20),
                  Divider(color: Theme.of(context).colorScheme.inversePrimary),

                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total:', 
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${shop.cartTotal.toStringAsFixed(2)} DT',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  
                  Center(
                    child: _buildOrderButton(context, shop),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  
  Widget _buildBuyNowButton(BuildContext context, Shop shop) {
    return GestureDetector(
      onTap: () {
       
        _showOrderSummary(context, shop);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF333333), 
          borderRadius: BorderRadius.circular(50),
        ),
        child: const Text(
          'BUY NOW',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<Shop>(
      builder: (context, shop, child) {
       
        final bool isCartNotEmpty = shop.cart.isNotEmpty;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Cart'),
            backgroundColor: Theme.of(context).colorScheme.background,
          ),
          body: Column(
            children: [
              
              Expanded(
                child: ListView.builder(
                  itemCount: shop.cart.length,
                  itemBuilder: (context, index) {
                    final cartItem = shop.cart[index];
                    return _buildCartItem(context, cartItem);
                  },
                ),
              ),

              
              
              
              if (isCartNotEmpty) 
                Padding(
                  padding: const EdgeInsets.only(top: 25.0, bottom: 25.0),
                  
                  child: _buildBuyNowButton(context, shop), 
                ),
              
              
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Totale', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('${shop.cartTotal.toStringAsFixed(2)} DT', style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        );
      },
    );
  }
}