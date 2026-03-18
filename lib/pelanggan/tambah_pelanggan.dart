import 'package:flutter/material.dart';

class TambahPelanggan extends StatefulWidget {
  const TambahPelanggan({super.key});
  @override
  State<TambahPelanggan> createState() => _TambahPelangganState();
}

class _TambahPelangganState extends State<TambahPelanggan> {
  bool showInTransaction1 = false;
  bool showInTransaction2 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: const Text(
          'Tambah Pelanggan',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
        backgroundColor: const Color(0xFFEAE0D5), 
      ),
      body: Container(
        // Warna background
        margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 0),
        
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //BAGIAN 1
              const Text(
                "Tambah Pelanggan",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 200),
              ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFEAE0D5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                textStyle: TextStyle(fontSize: 20),
              ),
              child: const Text(
                'Buat Akun',
                style: TextStyle(color: Colors.black),
              ),
            ),
              ]
            ),
            const SizedBox(height: 50),

            Center(
              child: TextButton(
                onPressed: () {
                  print("Google di klik");
                },
                child: Image.asset("images/Gallery.jpg", width: 100, height: 100),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.camera_alt_sharp, color: Color(0xFFEAE0D5), ),
                SizedBox(width: 30),
                Icon(Icons.image, color: Color(0xFFEAE0D5)),
                SizedBox(width: 30),
                Icon(Icons.cancel, color: Color(0xFFEAE0D5)),
              ],
            ),

            const SizedBox(height: 40),

            TextField(
              decoration: InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 26),
            TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 26),
            TextField(
              decoration: InputDecoration(
                labelText: 'Telepon',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 26),
            TextField(
              decoration: InputDecoration(
                labelText: 'Alamat',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 26),
            
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                  backgroundColor: Color(0xFFEAE0D5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  print("Masuk button clicked");
                },
                child: const Text("SIMPAN", style: TextStyle(color: Colors.black),),
              ),
            ),
      

              ],
            ),
            
            
        ),
      );
  }
}