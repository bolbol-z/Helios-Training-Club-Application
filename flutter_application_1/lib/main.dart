

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import 'auth/login_or_register.dart';
import 'package:flutter_application_1/themes/theme_provider.dart';
import 'package:flutter_application_1/models/shop.dart'; 

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => Shop()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   
    final themeProvider = context.watch<ThemeProvider>();
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginOrRegister(),
     
      theme: themeProvider.themeData, 
    ); // MaterialApp
  }
}