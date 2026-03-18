import 'package:flutter/material.dart';
import '../model/pelanggan_model.dart';
import 'item_pelanggan.dart';
import 'tambah_pelanggan.dart';

class PelangganPage extends StatelessWidget {
  PelangganPage({super.key});

  final List<Pelanggan> items = [
    Pelanggan(),
    Pelanggan(
      nama_pelanggan: "Ferdynand",
      email: "Ferdynand123@gmail.com",
      alamat: "JL. Kalilo",
      telp: "012345678",
    ),
    Pelanggan(
      nama_pelanggan: "Septa",
      email: "Septa1@gmail.com",
      alamat: "JL. Kalilo",
      telp: "012345678",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pelanggan',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: const Color(0xFFEAE0D5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ItemPelanggan(item: items[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFEAE0D5),
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TambahPelanggan(),
            ),
          );
        },
      ),
    );
  }
}
