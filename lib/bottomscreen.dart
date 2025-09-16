import 'package:flutter/material.dart';
import 'package:machinetest01/cart.dart';
import 'package:machinetest01/categories.dart';
import 'package:machinetest01/foodfirst.dart';
import 'package:machinetest01/home.dart';
import 'package:machinetest01/pizaprofile.dart';
import 'package:machinetest01/tabar.dart';

class BottamScreen extends StatefulWidget {
  BottamScreen({super.key});

  @override
  State<BottamScreen> createState() => _BottamScreenState();
}

class _BottamScreenState extends State<BottamScreen> {
  @override
  List pages = [ HomePage(),Categories(),  Pizacart(),Pizaprofile()];

  int _selectedIndex = 0;

  select(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.redAccent,
        currentIndex: _selectedIndex,
        onTap: select,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            activeIcon: Icon(Icons.home, color: Colors.red),
            label: "home"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search, color: Colors.grey),
            label: "Search"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            activeIcon: Icon(Icons.home, color: Colors.grey),
            label: "Cart"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            activeIcon: Icon(Icons.person, color: Colors.grey),
            label: "profile"
          ),
        ],
      ),
    );
  }
}
