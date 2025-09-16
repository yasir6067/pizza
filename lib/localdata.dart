import 'package:flutter/material.dart';
import 'package:machinetest01/model.dart';

List homefoody = [
  {
    "color": Colors.red,
    "image": "images/burger-removebg-preview.png",
    "text": "Burger",
  },
  {
    "color": Colors.grey.shade100,
    "image": "images/pizza-removebg-preview.png",
    "text": "Pizza",
  },
  {
    "color": Colors.grey.shade100,
    "image": "images/momos-removebg-preview.png",
    "text": "Momos",
  },
  {
    "color": Colors.grey.shade100,
    "image": "images/pastry-removebg-preview.png",
    "text": "Pastry",
  },
];
List<ProductModel> deals = [
 ProductModel(name: 'Buff Burger', price: 99, des: 'asjndja', image: 'images/burger-removebg-preview.png'),
 ProductModel(name: 'Chicken Burger', price: 99, des: 'non-veg', image: "images/burger-removebg-preview.png"),
 ProductModel(name: 'spaicy Burger', price: 120, des: 'non-veg', image: "images/burger-removebg-preview.png"),
  ProductModel(name: 'juicy Burger', price: 170, des: 'non-veg', image: "images/burger-removebg-preview.png"),

  // {
  //   "image": "images/burger-removebg-preview.png",
  //   "title": "Chicken Burger",
  //   "price": "Rs.370",
  // },
  // {
  //   "image": "images/burger-removebg-preview.png",
  //   "title": "Zinger Burger",
  //   "price": "Rs.290",
  // },
  // {
  //   "image": "images/burger-removebg-preview.png",
  //   "title": "Veg Burger",
  //   "price": "Rs.210",
  // },
];

List<Map<String, dynamic>> profileList = [
  {"icon": Icons.privacy_tip, "title": "Privacy"},
  {"icon": Icons.history, "title": "History"},
  {"icon": Icons.help_outline, "title": "Help&Support"},
  {"icon": Icons.settings, "title": "Settings"},
  {"icon": Icons.person_add_alt, "title": "Invite a Friend"},
  {"icons": Icons.logout, "title": "Logout"},
];
List<Map<String, dynamic>> cartList = [
  {
    "image": "images/burger-removebg-preview.png",
    "title": "Buff Burger",
    "sub": "veg",
    "price": "Rs.340",
    "subtitle": "Qty:2"
  },
  {
    "image": "images/pizza-removebg-preview.png",
    "title": "Pizza",
    "sub": "non-veg",
    "price": "Rs.235",
    "subtitle": "Qty:1"
  },
   {
    "image": "images/momos-removebg-preview.png",
    "title": "Momos",
    "sub": "non-veg",
    "price": "Rs.199",
    "subtitle": "Qty:5"
  },
  {
    "image": "images/burger-removebg-preview.png",
    "title": "Chicken Burger",
    "sub": "non-veg",
    "price": "Rs.110",
    "subtitle": "Qty:1"
  },
  {
    "image": "images/clubsandwich-removebg-preview.png",
    "title": "Club Sandwich",
    "sub": "non-veg",
    "price": "Rs.140",
    "subtitle": "Qty:2"

  },
  {
    "image": "images/shawarma-removebg-preview.png",
    "title": "Shawarma",
    "sub": "non-veg",
    "price": "Rs.180",
    "subtitle": "Qty:2"
  },
  {
    "image": "images/loadedfries.png",
    "title": "Loaded fries",
    "sub": "non-veg",
    "price": "Rs.260",
    "subtitle": "Qty:3"
  },
];

List<Map<String, dynamic>> categorylist = [
  {
    "image": "images/burger-removebg-preview.png",
    "title": "Non-Veg"
  },
   {
    "image": "images/vegmeals-removebg-preview.png",
    "title": "Veg"
  },
  {
    "image": "images/snaks-removebg-preview.png",
    "title": "Snaks"
  },
   {
    "image": "images/juice-removebg-preview.png",
    "title": "Juice"
  },
   {
    "image": "images/Desserts-removebg-preview.png",
    "title": "Desserts"
  },
  {
    "image": "images/salad-removebg-preview.png",
    "title": "Salad"
  },
  {
    "image": "images/cake-removebg-preview.png",
    "title": "Cake"
  },
  

];

List<String> incredientlist = [
  "4 cup water",
  "1 tablespoon plus 1/4 teaspoon kosher salt, divided",
  "1/3 cup uncooked pearl barley, rinsed",
  "1 dried bay leaf",
  "1 pound fresh button mushrooms, stemmed and quartered"
    
];
List<Map<String, dynamic>> alsolikelist =[
  {
    "image":  "images/clubsandwich-removebg-preview.png",
    "title": "Club Sandwich"
  },
  {
    "image":  "images/shawarma-removebg-preview.png",
    "title": "Shawarma"
  },
  {
    "image":  "images/pizza-removebg-preview.png",
    "title": "Pizza"
  },
];
List<Map<String, dynamic>> pizalikealso =[
  {
    "image":  "images/clubsandwich-removebg-preview.png",
    "title": "Club Sandwich"
  },
  {
    "image":  "images/shawarma-removebg-preview.png",
    "title": "Shawarma"
  },
  {
    "image":  "images/burger-removebg-preview.png",
    "title": "Pizza"
  },
];


