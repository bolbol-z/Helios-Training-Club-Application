// flutter_application_1/lib/themes/dark_mode.dart: (لم يتغير، ولكنه صحيح)

import 'package:flutter/material.dart';
ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
  surface: const Color.fromARGB(255, 20, 20, 20),
  primary: const Color.fromARGB(255, 122, 122, 122),
  secondary: const Color.fromARGB(255, 30, 30, 30),
  tertiary: const Color.fromARGB(255, 47, 47, 47),
  // ✅ نجعله رمادي فاتح (لون النص الأساسي على خلفية داكنة)
  inversePrimary: Colors.grey.shade300, 
),
);