import 'package:flutter/material.dart';

class ShiftPage extends StatefulWidget {
  const ShiftPage({Key? key}) : super(key: key);

  @override
  State<ShiftPage> createState() => _ShiftPageState();
}

class _ShiftPageState extends State<ShiftPage> {
  final TextEditingController saldoAwalController = TextEditingController();
  String selectedCashdrawer = "Cashdrawer 1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mulai Shift'),
        backgroundColor: Color(0xFFEAE0D5),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Dropdown Pilih Cashdrawer
            DropdownButtonFormField<String>(
              value: selectedCashdrawer,
              items: [
                "Cashdrawer 1",
                "Cashdrawer 2",
                "Cashdrawer 3",
              ].map((drawer) => DropdownMenuItem(
                    value: drawer,
                    child: Text(drawer),
                  )).toList(),
              decoration: InputDecoration(
                labelText: 'Pilih Cashdrawer',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  selectedCashdrawer = value!;
                });
              },
            ),
            const SizedBox(height: 20),

            // Input Saldo Awal
            TextField(
              controller: saldoAwalController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan Saldo Awal',
                prefixText: 'Rp ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Tombol Mulai Shift
            ElevatedButton(
              onPressed: () {
                final saldoAwal = saldoAwalController.text;

                if (saldoAwal.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Saldo Awal harus diisi!'),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Shift dimulai dengan $selectedCashdrawer dan Saldo Awal Rp $saldoAwal',
                          style: TextStyle(color: Colors.black)),
                      backgroundColor: Color(0xFFEAE0D5),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFEAE0D5),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                'Mulai Shift',
                style: TextStyle(fontSize: 18, color: Colors.black), 
              ),
            ),
          ],
        ),
      ),
    );
  }
}


