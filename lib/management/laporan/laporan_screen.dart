import 'package:flutter/material.dart';
import 'package:kasir/management/laporan/laporan_add.dart';
import 'package:kasir/management/laporan/laporan_service.dart';
import 'package:kasir/model/laporan_model.dart';

class ScreenLaporan extends StatefulWidget {
  @override
  _ScreenLaporanState createState() => _ScreenLaporanState();
}

class _ScreenLaporanState extends State<ScreenLaporan> {
  late Future<List<Laporan>> _laporanList;

  @override
  void initState() {
    super.initState();
    _laporanList = LaporanService().fetchLaporan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Laporan'),
        backgroundColor: const Color(0xFFEAE0D5),
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<Laporan>>(
              future: _laporanList,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                      child: Text('Terjadi kesalahan: ${snapshot.error}'));
                } else if (snapshot.hasData) {
                  final laporanList = snapshot.data!;
                  return ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: laporanList.length,
                    itemBuilder: (context, index) {
                      final laporan = laporanList[index];
                      return Card(
                        elevation: 5,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                laporan.judul,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text('Tanggal: ${laporan.tanggal}'),
                              Text('Deskripsi: ${laporan.deskripsi}')
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else {
                  return const Center(child: Text('Tidak ada data laporan'));
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFEAE0D5),
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LaporanAdd(),
            ),
          );
        },
      ),
    );
  }
}
