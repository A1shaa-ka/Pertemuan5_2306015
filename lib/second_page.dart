import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  //inisialisasi data produk
  final String name;
  final int price;
  final String imageUrl;
  final String description;

  //constructor untuk menerima data produk
    SecondPage({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description
    });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman home"),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          Image.network(
            imageUrl,
            width: 200,
            height: 300,
            fit: BoxFit.cover,
            ),
            Text(
                  name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  price.toString(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.yellow,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
        ],
      )
    );
  }
}