import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:machinetest01/bottomscreen.dart';
import 'package:machinetest01/home.dart';

class Foodfirst extends StatefulWidget {
  const Foodfirst({super.key});

  @override
  State<Foodfirst> createState() => _FoodfirstState();
}

class _FoodfirstState extends State<Foodfirst> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 120,
              backgroundImage: AssetImage("images/pizza-removebg-preview.png"),
            ),
            SizedBox(height: 50),
            InkWell(onTap: () {
                        Fluttertoast.showToast(msg: "welcome to home page");
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => BottamScreen()),
                        );
                      },
              child: Container(
                width: 280,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Center(
                  child: Text(
                    "Get Started",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.red),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
