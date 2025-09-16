import 'package:flutter/material.dart';
import 'package:machinetest01/localdata.dart';

class Pizacart extends StatefulWidget {
  const Pizacart({super.key});

  @override
  State<Pizacart> createState() => _PizacartState();
}

class _PizacartState extends State<Pizacart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(Icons.menu),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: ListView.separated(
        itemBuilder: (context, index) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        cartList[index]["image"],
                        height: 100,
                        width: 100,
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 20, top: 10),
                            child: Text(
                              cartList[index]["title"],
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          Text(
                            cartList[index]["sub"],
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          Text(
                            cartList[index]["price"],
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      IconButton(onPressed: () {}, icon: Icon(Icons.close)),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        separatorBuilder: (context, index) => Divider(height: 10),
        itemCount: cartList.length,
      ),
    );
  }
}
