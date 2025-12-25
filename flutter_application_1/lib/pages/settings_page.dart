import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/themes/theme_provider.dart';
import 'package:provider/provider.dart';
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text("Paramètres"),
      backgroundColor: Theme.of(context).colorScheme.surface,
      centerTitle: true,
    ),
    backgroundColor: Theme.of( context).colorScheme.surface,
    body: Column(
      children: [
        Container(
          decoration:
           BoxDecoration(color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(15),
            ),
           margin: const EdgeInsets.only(left:25, right: 25, top: 10),
            padding: const EdgeInsets.all(25),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
          
              // dark mode 
              Text("Mode Sombre",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,),
                ),
          
          
              //switch
              CupertinoSwitch
              (value: Provider.of<ThemeProvider>(context , listen: false).isDarkMode, // button switch bcg nbadlo theme
               onChanged: (value)=>Provider.of<ThemeProvider>(context , listen: false).toggleTheme(),
               ),
            ],
          ),
        )
      ],
    ),


  );
 }
}