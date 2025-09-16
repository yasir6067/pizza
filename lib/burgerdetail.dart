

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:machinetest01/localdata.dart';

class Burgerdetail extends StatefulWidget {
  final String image;
  final String name;
  final String price;
  const Burgerdetail({super.key,required this.image,required this.name,required this.price});

  @override
  State<Burgerdetail> createState() => _BurgerdetailState();
}

class _BurgerdetailState extends State<Burgerdetail> {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Burger")),
        backgroundColor: Colors.redAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.brown,
                ),
                child: Image.asset("images/burger-removebg-preview.png"),
              ),
              SizedBox(height: 20,),
              Text(
                widget.name,
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Icon(Icons.currency_rupee, color: Colors.green, size: 28),
                  Text(
                    widget.price,
                    style: TextStyle(fontSize: 28, color: Colors.green),
                  ),
                ],
              ),
              Text(
                "Spice up your bite with our Mexican Grilled Chicken & Cheese Burger, with grilled chicken patty, roasted chipotle sauce, jalapenos, tomato, and cheese slice in toasted buns. Packed with bold Mexican flavor! ",
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
              SizedBox(height: 20),
              Text(
                "Incredients:",
                style: TextStyle(color: Colors.black, fontSize: 24),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: incredientlist.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.circle_notifications_rounded,size: 14,),
                    title: Text(
                      incredientlist[index],
                      style: TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),
              Divider(height: 10, color: Colors.grey),
              // SizedBox(height: 20),
              Text("You Also Like", style: TextStyle(fontSize: 22,fontWeight: FontWeight.w700)),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                itemCount: alsolikelist.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade100,
                        ),
                        child: Image.asset(alsolikelist[index]["image"]),
                      ),
                      Text(alsolikelist[index]["title"],style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),)
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
