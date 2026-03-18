import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  bool showInTransaction1 = false;
  bool showInTransaction2 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                "Tambah Barang",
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
                labelText: 'Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 26),
            TextField(
              decoration: InputDecoration(
                labelText: 'Product Type',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Checkbox(
                  value: showInTransaction1,
                  activeColor: Color.fromARGB(
                      255, 2, 175, 91), // Set the active color here
                  onChanged: (bool? value) {
                    setState(() {
                      showInTransaction1 = value!;
                    });
                  },
                ),
                const Text("Show in Transaction"),
              ],
            ),

            Row(
              children: [
                Checkbox(
                  value: showInTransaction2,
                  activeColor: Color.fromARGB(
                      255, 2, 175, 91), // Set the active color here
                  onChanged: (bool? value) {
                    setState(() {
                      showInTransaction2 = value!;
                    });
                  },
                ),
                const Text("Show in Transaction"),
              ],
            ),
            const SizedBox(height: 20),
            // Stok & Kode
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "Stock*",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "Code*",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "Basic Price*",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "Selling Price*",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Cateory',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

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
                child: const Text("Masuk", style: TextStyle(color: Colors.black),),
              ),
            ),
      

              ],
            ),
            
            
        ),
      );
  }
}