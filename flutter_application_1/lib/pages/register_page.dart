// flutter_application_1/lib/pages/register_page.dart:
import 'package:flutter/material.dart';

import '../components/my_button.dart';
import '../components/my_textfield.dart';
import '../services/auth_service.dart'; // ✅ Import authentication service

class RegisterPage extends StatefulWidget {
    final void Function()? onTap;

  const RegisterPage({
    super.key, 
    required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  //text editiong controller
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();
  final AuthService _authService = AuthService(); // ✅ Create service instance

  // Registration function (updated to connect to the API)
  void register() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmpasswordController.text.trim();

    // 1. Check if passwords match
    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("The password and password confirmation do not match.")),
      );
      return;
    }
    
    // 2. Check for empty fields
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields.")),
      );
      return;
    }

    // 3. Call the registration function via the authentication service
    final success = await _authService.register(email, password);

    if (success) {
      // ✅ Registration successful
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registration was successful. You can now log in."), backgroundColor: Colors.green),
      );
      // Navigate to the login page (via onTap function)
      widget.onTap?.call(); 
    } else {
      // ❌ Registration failed
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registration failed. The email address may already be registered."), backgroundColor: Colors.red),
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
          // 🛑 Icon replaced by text:

          // 1. Large Text (HELIOS)
          Text(
            'HELIOS',
            style: TextStyle(
              fontFamily: 'Birds of Paradise', 
              fontSize: 48, 
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary, 
            ),
          ),
          
          // 2. Small Text (Chase the higher self)
          Text(
            "Chase the higher self",
            style: TextStyle(
              color: Theme.of(context).colorScheme.inversePrimary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 50), 
          
          // 3.  Translated: "Create your account"
          Text(
            "Create your account", 
            style: TextStyle(
              fontSize:16,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),

          const SizedBox(height: 25),
          // email
          MyTextField(
            controller: emailController,
            hintText: 'Email', //placehoolder text
            obscureText: false,
          ),

           const SizedBox(height: 25),
          // password
          MyTextField(
            controller: passwordController,
            // 4. Translated: 'Password'
            hintText: 'Password', 
            obscureText: true,
          ),
             const SizedBox(height: 25),
          // confirmation password
          MyTextField(
            controller: confirmpasswordController,
            // 5.  Translated: 'Confirm Password'
            hintText: 'Confirm Password', 
            obscureText: true,
          ),

          const SizedBox(height: 25),
          // button register
          MyButton(
            // 6. Translated: "Register"
            text: "Register", 
            onTap: register, 
          ),

          const SizedBox(height: 25),
          // register now
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                // 7. ✅ Translated: "Already have an account?"
                "Already have an account?",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              GestureDetector(
                onTap: widget.onTap,
                child: Text(
                  // 8. ✅ Translated: "Login"
                  "Login",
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