import 'package:flutter/material.dart';

import 'package:machinetest01/foodfirst.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: HomePage(),
      home: Foodfirst(),
      // home: Pizaprofile(),
      // home: Fluttertoster(),
        // home: Pizacart(),
      // home: Burgerdetail(),
      // home: Pizadetails(),
      
      
    
    );
  }
}
