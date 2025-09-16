import 'package:flutter/material.dart';
import 'package:machinetest01/localdata.dart';

class Pizadetails extends StatefulWidget {
  const Pizadetails({super.key});

  @override
  State<Pizadetails> createState() => _PizadetailsState();
}

class _PizadetailsState extends State<Pizadetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Pizza")),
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
                child: Image.asset("images/pizza-removebg-preview.png"),
              ),
              SizedBox(height: 20),
              Text(
                "Pizza",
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
                    "299",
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
                    leading: Icon(Icons.circle_notifications_rounded, size: 14),
                    title: Text(
                      incredientlist[index],
                      style: TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              Text(
                "You Also Like",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                itemCount: pizalikealso.length,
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
                        child: Image.asset(pizalikealso[index]["image"]),
                      ),
                      Text(
                        pizalikealso[index]["title"],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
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
