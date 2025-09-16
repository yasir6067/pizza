import 'package:flutter/material.dart';
import 'package:machinetest01/burgerdetail.dart';
import 'package:machinetest01/localdata.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tablength = 3;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tablength,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "menu",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          actions: [
            CircleAvatar(backgroundImage: AssetImage("images/user.jpg")),
            SizedBox(width: 20),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: "Search for anything",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    fillColor: Colors.white,
                    filled: true,
                  ),
                ),
                SizedBox(height: 30),
                GridView.builder(
                  shrinkWrap: true,
                  itemCount: homefoody.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: homefoody[index]["color"],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Image.asset(homefoody[index]["image"]),
                        ),
                        const SizedBox(height: 5),
                        Text(homefoody[index]["text"]),
                      ],
                    );
                  },
                ),
                // SizedBox(height: 20),
                Text(
                  "Frday Offer",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Stack(
                  children: [
                    Container(
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color.fromARGB(192, 240, 15, 15),
                            Colors.red.shade200,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5),
                          Text(
                            "Get",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                          Text(
                            "FREE COKE",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "On every burger",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 250,
                      child: Image.asset(
                        "images/pepsiburger-removebg-preview.png",
                        height: 180,
                        width: 180,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 50),
                Text(
                  "Today's Deal",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                TabBar(
                  labelColor: Colors.black,
                  indicatorColor: Colors.green,
                  tabs: [
                    Tab(
                      child: Text(
                        "Trending Offer",
                        style: TextStyle(
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    Tab(
                      child: Text(
                        "Special Offer",
                        style: TextStyle(
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    Tab(
                      child: Text(
                        "Sunday Offer",
                        style: TextStyle(
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  child: GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemCount: deals.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 150,
                          width: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey.shade100,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Burgerdetail(
                                          image: deals[index].image,
                                          name: deals[index].name,
                                          price: deals[index].price.toString(),
                                        ),
                                      ),
                                    );
                                  },
                                  child: Image.asset(
                                    deals[index].image,
                                    height: 120,
                                    width: 120,
                                  ),
                                ),
                              ),
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Row(
                                    children: [
                                      Text(
                                        deals[index].name,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 14),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      deals[index].price.toString(),
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: const Color.fromARGB(
                                          255,
                                          194,
                                          176,
                                          18,
                                        ),
                                      ),
                                    ),
                                    CircleAvatar(
                                      radius: 10,
                                      backgroundColor: Colors.green,
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
