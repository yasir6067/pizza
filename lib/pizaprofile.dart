import 'package:flutter/material.dart';
import 'package:machinetest01/localdata.dart';

class Pizaprofile extends StatefulWidget {
  const Pizaprofile({super.key});

  @override
  State<Pizaprofile> createState() => _PizaprofileState();
}

class _PizaprofileState extends State<Pizaprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.menu, color: Colors.white),
          ),
        ],
        title: Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color.fromARGB(255, 93, 10, 4),
      ),
      body: Column(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage("images/yasir-profile.jpg"),
              ),
            ),
          ),
          Text(
            "Thoms shebin",
            style: TextStyle(
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 30),
          Expanded(
            child: ListView.separated(
              itemCount: profileList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  tileColor: Colors.white,
                  leading: Icon(profileList[index]["icon"],color: Colors.black,),
                  title: Text(profileList[index]["title"]),
                  trailing: Icon(Icons.arrow_forward_ios),
                );
              },
              separatorBuilder: (context, index) {
                return  Divider(height: 2, color: Colors.grey);
           
              }
              ),   
          ),
        ],
      ),
    );
  }
}
