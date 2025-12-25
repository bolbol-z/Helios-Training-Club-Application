

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 

import 'package:flutter_application_1/components/my_drawer.dart';
import 'package:flutter_application_1/components/app_bar.dart';
import 'package:flutter_application_1/components/my_tabe-bar.dart';
import 'package:flutter_application_1/models/clothes.dart'; 
import 'package:flutter_application_1/models/shop.dart'; 

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
@override
void initState() {
  super.initState();
  _tabController = TabController(length: 3, vsync: this);
}

@override
void dispose() {
  _tabController.dispose();
 super.dispose();
}

  
  Widget _buildAddItemButton(Clothes clothes) {
    final Color normalColor = const Color(0xFF606676);
    final Color hoverColor = const Color(0xFFE5E4E2);
    final Color hoverTextColor = const Color(0xFF606676);
    final Color normalTextColor = Colors.white;

    final shop = Provider.of<Shop>(context, listen: false);

    ValueNotifier<bool> isHovering = ValueNotifier(false);

    return MouseRegion(
      onEnter: (event) => isHovering.value = true,
      onExit: (event) => isHovering.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: isHovering,
        builder: (context, hovering, child) {
          return GestureDetector(
            onTap: () {
              shop.addToCart(clothes); 
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  
                  duration: const Duration(seconds: 2), 
                  
                  content: Text('${clothes.name} Added to cart successfully!'),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: hovering ? hoverColor : normalColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Text(
                'Add Item',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: hovering ? hoverTextColor : normalTextColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _buildGridItem(BuildContext context, Clothes clothes) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface, 
        borderRadius: BorderRadius.circular(30), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 5), 
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25), 
                child: Image.asset(
                  clothes.imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  clothes.name,
                  style: TextStyle(
                    
                    color: Theme.of(context).colorScheme.inversePrimary, 
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${clothes.price.toStringAsFixed(2)} DT',
                  style: TextStyle(
                    
                    color: Theme.of(context).colorScheme.primary, 
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
              ],
            ),
          ),

          _buildAddItemButton(clothes), 
        ],
      ),
    );
  }

  
  Widget _buildClothesItem(BuildContext context, Clothes clothes) {
    return ListTile(
      leading: Image.asset(
        clothes.imagePath,
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
      title: Text(
        clothes.name,
        style: TextStyle(
          color: Theme.of(context).colorScheme.inversePrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        '${clothes.price.toStringAsFixed(2)} DT',
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.add_shopping_cart),
        onPressed: () {
          Provider.of<Shop>(context, listen: false).addToCart(clothes);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              
              duration: const Duration(seconds: 2), 
              
              content: Text('${clothes.name} Added to cart successfully!'),
            ),
          );
        },
      ),
    );
  }
  
  
  Widget _buildTrainingContainer(String imagePath) {
    const Color containerBgColor = Color(0xFFD5D5D5); 
    const Color buttonColor = Color(0xFF2A2A2A); 
    const Color buttonTextColor = Color(0xFFD5D5D5); 

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 25.0),
      decoration: BoxDecoration(
        color: containerBgColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              height: 200, 
              width: double.infinity,
            ),
          ),
          
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
            child: GestureDetector(
              onTap: () {
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Registration button pressed')),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Center(
                  child: Text(
                    "register",
                    style: TextStyle(
                      color: buttonTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  
  @override
  Widget build(BuildContext context) {
    
    final Color safeTitleColor = Theme.of(context).colorScheme.inversePrimary;

    return Consumer<Shop>(
      builder: (context, shop, child) {
        return Scaffold(
          drawer: MyDrawer(), 

          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              MySliverAppBar(
                child: Image.asset('assets/se2.jpg',
                  fit: BoxFit.cover,
                ),
                title: MyTabBar(tabController: _tabController), 
              ),
            ],

            body:TabBarView(
              controller: _tabController,
              children: [
                
                 Column(
                   children: [
                    
                     Padding(
                       padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
                       child: Center(
                         child: Text(
                           "COLLECTION 004",
                           style: TextStyle( 
                             fontSize: 24,
                             fontWeight: FontWeight.w900,
                             color: safeTitleColor, 
                           ),
                         ),
                       ),
                     ),
                     
                     Expanded(
                       child: Padding(
                         padding: const EdgeInsets.symmetric(horizontal: 10.0),
                         child: GridView.builder(
                           itemCount: shop.clothes.length, 
                           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                             crossAxisCount: 2, 
                             childAspectRatio: 0.75, 
                             crossAxisSpacing: 15,
                             mainAxisSpacing: 15,
                           ),
                           itemBuilder: (context, index) {
                             final clothesItem = shop.clothes[index]; 
                             return _buildGridItem(context, clothesItem);
                           },
                         ),
                       ),
                     ),
                   ],
                 ),
                 
                 ListView(
                  children: [
                    
                    Padding(
                       padding: const EdgeInsets.only(top: 20.0, bottom: 20.0, left: 10.0, right: 10.0),
                       child: Center(
                         child: Text(
                           "COLLECTION 004",
                           style: TextStyle(
                             fontSize: 24,
                             fontWeight: FontWeight.w900,
                             color: safeTitleColor, 
                           ),
                         ),
                       ),
                     ),
                    
                    // GridView للملابس
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(), 
                        shrinkWrap: true, 
                        itemCount: shop.clothes.length, 
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, 
                          childAspectRatio: 0.75, 
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                        itemBuilder: (context, index) {
                          final clothesItem = shop.clothes[index]; 
                          return _buildGridItem(context, clothesItem);
                        },
                      ),
                    ),
                    
                    // === قسم المعدات (EQUIPMENT) ===
                    Padding(
                       padding: const EdgeInsets.only(top: 40.0, bottom: 20.0, left: 10.0, right: 10.0),
                       child: Center(
                         child: Text(
                           "EQUIPMENT",
                           style: TextStyle(
                             fontSize: 24,
                             fontWeight: FontWeight.w900,
                             color: safeTitleColor, 
                           ),
                         ),
                       ),
                     ),
                    
                    // GridView للمعدات
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(), 
                        shrinkWrap: true, 
                        itemCount: shop.equipment.length, 
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, 
                          childAspectRatio: 0.75, 
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                        itemBuilder: (context, index) {
                          final equipmentItem = shop.equipment[index]; 
                          return _buildGridItem(context, equipmentItem);
                        },
                      ),
                    ),
                    const SizedBox(height: 50), 
                  ],
                 ),
               
                 SingleChildScrollView( 
                   child: Column(
                     children: [
                       const SizedBox(height: 20),
                       
                       
                       Text( 
                         "Join us at",
                         style: TextStyle(
                           fontSize: 18,
                           color: safeTitleColor, 
                         ),
                       ),
                       
                       
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           
                           Text(
                             "HELIOS",
                             style: TextStyle(
                               fontFamily: 'Birds of Paradise', 
                               fontSize: 24,
                               fontWeight: FontWeight.bold,
                               color: safeTitleColor, 
                             ),
                           ),
                           
                           
                           Text( 
                             " TRAINING CLUB",
                             style: TextStyle(
                               fontSize: 24,
                               fontWeight: FontWeight.bold,
                               color: safeTitleColor, 
                             ),
                           ),
                         ],
                       ),

                       const SizedBox(height: 25),
                       
                       
                       _buildTrainingContainer('assets/MT.png'), 
                       
                       
                       _buildTrainingContainer('assets/BT.png'), 

                       
                       _buildTrainingContainer('assets/GT.png'), 
                       
                       const SizedBox(height: 50), 
                     ],
                   ),
                 ),
                 
                
              ],
              
            ),
          ),
        );
      },
    );
  }
}