import 'package:flutter/material.dart';

class MyTabBar extends StatelessWidget {
  final TabController tabController;

  const MyTabBar({
    super.key, 
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Container( 
      child: TabBar(
        controller: tabController,
        tabs: [ 
          
          const Tab( 
            icon: Icon(Icons.shopping_bag_outlined),
            text: 'Collection',
          ), 
          
          // 2. Shop Tab (using a store icon)
          const Tab(
            icon: Icon(Icons.storefront),
            text: 'Shop',
          ),
          
          // 3. Account Tab (using a person icon)
          const Tab(
          icon: Icon(Icons.fitness_center), // Using a dumbbell/weight icon
          text: 'Training',
         ),
        ], 
      ), 
    ); 
  }
}