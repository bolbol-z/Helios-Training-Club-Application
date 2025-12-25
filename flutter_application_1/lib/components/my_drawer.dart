// flutter_application_1/lib/components/my_drawer.dart (الكود المُعدَّل)

import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/my_dawer_title.dart';

import '../pages/settings_page.dart';
import '../pages/login_page.dart'; 

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    

    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          // logo
          Padding(
            padding: const EdgeInsets.only(top: 50.0),
            child: const Text('HELIOS',style: TextStyle(fontFamily: 'Birds of Paradise', fontSize: 24,fontWeight: FontWeight.bold,),),
          ),

          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Divider(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),
          
          
          MyDawerTitle(
            text: "H O M E", 
            icon: Icons.home,
            onTap: () => Navigator.pop(context), 
          ),

          
          MyDawerTitle(
            text: "S E T T I N G S", 
            icon: Icons.settings,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
            },
          ),

          const Spacer(), 

          
          MyDawerTitle(
            text: "L O G O U T", 
            icon: Icons.logout,
            onTap: () {
              
              Navigator.pop(context);

             
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage(onTap: null)),
                (route) => false, 
              );
            },
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }
}