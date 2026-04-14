import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  //membuat data produk
  final String name = "Produk 1";
  final int price = 100000;
  final String imageUrl = "https://picsum.photos/id/2/367/267";
  final String description = "Ini produk keren banget loh, kamu harus beli!";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //inisialisasi route
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name: name, price: price, imageUrl: imageUrl
        ),
        '/second': (context) => SecondPage(
          name: name, price: price, imageUrl: imageUrl, description: description
        ),
      },
    );
  }
}