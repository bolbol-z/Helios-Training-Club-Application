

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import 'package:flutter_application_1/models/shop.dart'; 
import 'package:flutter_application_1/pages/cart_page.dart'; 

class MySliverAppBar extends StatelessWidget {
  final Widget child; 
  final Widget title; 

  const MySliverAppBar({
    super.key,
    required this.child,
    required this.title,
  });

  
  Color _getDynamicColor(BuildContext context) {
   
    const Color expandedColor = Colors.white; 
    
    
    final Color collapsedColor = Theme.of(context).colorScheme.inversePrimary; 
    
    
    final settings = context.dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
    
    double t = 1.0; 
    if (settings != null) {
      final double minExtent = settings.minExtent; 
      final double maxExtent = settings.maxExtent; 
      final double currentExtent = settings.currentExtent; 
      final double stretchRatio = (currentExtent - minExtent) / (maxExtent - minExtent);
      t = 1.0 - stretchRatio.clamp(0.0, 1.0); 
    }

    
    return Color.lerp(expandedColor, collapsedColor, t)!;
  }

  
  Widget _buildCartAction(BuildContext context, Color dynamicColor) {
    
    return Theme(
      data: Theme.of(context).copyWith(
        iconTheme: IconThemeData(color: dynamicColor),
      ),
      child: Consumer<Shop>(
        builder: (context, shop, child) {
          final cartCount = shop.totalItemsInCart;

          return Center(
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CartPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart),
                ),
                
                if (cartCount > 0)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red, 
                      shape: BoxShape.circle,
                      border: Border.all(color: Theme.of(context).colorScheme.surface, width: 1.5),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      cartCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 340,
      collapsedHeight: 120,
      floating: false,
      pinned: true,
      
      backgroundColor: Theme.of(context).colorScheme.surface,
      
      
      foregroundColor: _getDynamicColor(context), 

      
      actions: [
       
        Builder(
          builder: (context) {
            final dynamicColor = _getDynamicColor(context);
            return _buildCartAction(context, dynamicColor);
          },
        ),
      ],
      
      
      title: Builder(
        builder: (context) {
          final dynamicColor = _getDynamicColor(context);
          return Text(
            'HELIOS',
            style: TextStyle(
              fontFamily: 'Birds of Paradise', 
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: dynamicColor, 
            ),
          );
        },
      ),

      flexibleSpace: FlexibleSpaceBar(
        title: title, 
        centerTitle: true,
        background: child,
        collapseMode: CollapseMode.parallax,
        titlePadding: const EdgeInsets.all(16),
      ),
    );
  }
}