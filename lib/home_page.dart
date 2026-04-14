import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  //inisialisasi data produk
  final String name;
  final int price;
  final String imageUrl;

  //constructor untuk menerima data produk
    HomePage({
    required this.name,
    required this.price,
    required this.imageUrl,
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
              fontWeight: .bold
            ),
          ),
          Text(
            price.toString(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: .bold,
              color: Colors.yellow
            )
          ),
          ElevatedButton(
            child: Text("Lihat detail"),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
            )
        ],
      )
    );
  }
}
