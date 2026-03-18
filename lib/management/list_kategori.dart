import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: KategoriBarangPage()));
}

class KategoriBarangPage extends StatelessWidget {
  const KategoriBarangPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar dengan warna beige
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        backgroundColor: const Color(0xFFEAE0D5), 
        elevation: 1,
        title: const Text(
          'Kategori Barang',
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      // Body
      body: Column(
        children: [
          // Search Bar
          Container(
            color: const Color(0xFFEAE0D5),  // Latar Beige
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                hintText: 'Cari Kategori',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // ListTile: Kategori Barang
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  title: const Text(
                    'komponen elektronik',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('sisa : 0'),
                      Text('Modal : Rp 0'),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Fungsi hapus kategori
                    },
                  ),
                ),
              ],
            ),
          ),
          // Tombol Tambah Kategori
          Container(
            padding: const EdgeInsets.all(8.0),
            color: Colors.white,
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEAE0D5),  // Warna Beige
                  foregroundColor: Colors.black, // Warna teks hitam
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                onPressed: () {
                  // Fungsi tambah kategori
                },
                child: const Text(
                  'TAMBAH KATEGORI',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
