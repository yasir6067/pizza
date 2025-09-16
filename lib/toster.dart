import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Fluttertoster extends StatefulWidget {
  static var showToast;

  const Fluttertoster({super.key});

  @override
  State<Fluttertoster> createState() => _FluttertosterState();
}

class _FluttertosterState extends State<Fluttertoster> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Fluttertoast.showToast(msg: "This button clicked");
                },
                child: Container(
                  width: 250,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 216, 177, 36),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      'Click me',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ElevatedButton(onPressed: (){
//         Fluttertoast.showToast(msg: "this not valid");
//       }, child: Text("Click me"))
