// flutter_application_1/lib/themes/light_mode.dart

import 'package:flutter/material.dart';
ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    surface: Colors.grey.shade300, // خلفية فاتحة
    primary: const Color.fromARGB(255, 88, 88, 88), // لون العناصر الداكنة
    secondary: Colors.grey.shade100,
    tertiary: Colors.white,
    // ✅ نجعله أسود تقريباً (لون النص الأساسي على خلفية فاتحة)
    inversePrimary: Colors.black, // تم التعديل
  ),
);