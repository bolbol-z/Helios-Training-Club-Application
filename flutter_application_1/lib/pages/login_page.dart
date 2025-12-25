// flutter_application_1/lib/pages/login_page.dart:
import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/my_button.dart';
import 'package:flutter_application_1/components/my_textfield.dart';

import 'home_page.dart';
import 'register_page.dart'; 
import '../services/auth_service.dart'; 

class LoginPage extends StatefulWidget {
  final void Function()? onTap;

   const LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  //text editiong controller
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthService _authService = AuthService(); 

 
 void navigateToRegisterPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        
        builder: (context) => RegisterPage(onTap: () => Navigator.pop(context)),
      ),
    );
  }


 
  void login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter your email address and password.")),
      );
      return;
    }

    
    final success = await _authService.login(email, password);

    if (success) {
     
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login successful!"), backgroundColor: Colors.green),
      );
      
      Navigator.pushReplacement( 
        context,
        MaterialPageRoute(builder:(context) => const HomePage()),
      );
    } else {
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login failed. Check your details."), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Theme.of(context).colorScheme.surface ,
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         
          
          
          Text(
            'HELIOS',
            style: TextStyle(
              fontFamily: 'Birds of Paradise', 
              fontSize: 48, 
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary, 
            ),
          ),
          
          
          Text(
            "Chase the higher self",
            style: TextStyle(
              color: Theme.of(context).colorScheme.inversePrimary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),


          const SizedBox(height: 50), 
          // email
          MyTextField(
            controller: emailController,
            hintText: 'Email', //placehoolder text
            obscureText: false,// moch masquer
          ),

           const SizedBox(height: 25),
          // password
          MyTextField(
            controller: passwordController,
            hintText: 'Password', //placehoolder text
            obscureText: true,//  masquer ****
          ),

          const SizedBox(height: 25),
          // button login
          MyButton(text: "Connect", 
          onTap: login, 
          ),

          const SizedBox(height: 25),
          // register now
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account yet?",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),
              GestureDetector(
                onTap: navigateToRegisterPage, 
                child: Text(
                  "Register",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    ),
  );
 }
}