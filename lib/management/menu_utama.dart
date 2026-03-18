import 'package:flutter/material.dart';
import 'package:kasir/daftar_login/masuk.dart';
import 'package:kasir/management/laporan/laporan_screen.dart';
import 'package:kasir/management/list_barang_jada.dart';
import 'package:kasir/management/list_kategori.dart';
import 'package:kasir/management/list_stok.dart';
import 'package:kasir/shift/shiftpage.dart';
import 'package:kasir/transaksi/transaksi_penjualan_1.dart';
import 'package:kasir/pelanggan/item_pelanggan.dart';
import 'package:kasir/pelanggan/pelanggan.dart';

class MenuUtama extends StatelessWidget {
  const MenuUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Management',
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        centerTitle: false,
        backgroundColor: const Color(0xFFEAE0D5),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFEAE0D5),
              ),
              child: Text(
                'Kelompok 6',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Beranda'),
              onTap: () {
                // Navigasi ke halaman beranda
                Navigator.pop(context); // Menutup drawer
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Pengaturan'),
              onTap: () {
                // Navigasi ke halaman pengaturan
                Navigator.pop(context); // Menutup drawer
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Keluar'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Masuk()),
                );
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            const Divider(),
            costum_item_menu(
              icon_menu: Icons.shopping_bag_outlined,
              nama_menu_utama: "Barang Atau Jasa",
              tujuan_halaman: BarangPage(),
            ),
            const Divider(),
            costum_item_menu(
              icon_menu: Icons.category_outlined,
              nama_menu_utama: "Kategori Barang",
              tujuan_halaman: KategoriBarangPage(),
            ),
            const Divider(),
            costum_item_menu(
              icon_menu: Icons.trolley,
              nama_menu_utama: "Manajemen Stok",
              tujuan_halaman: StockManagementPage(),
            ),
            const Divider(),
            costum_item_menu(
              icon_menu: Icons.people_alt_outlined,
              nama_menu_utama: "Pelanggan",
              tujuan_halaman: PelangganPage(),
            ),
            const Divider(),
            costum_item_menu(
              icon_menu: Icons.receipt_long_outlined,
              nama_menu_utama: "Transaksi Penjualan",
              tujuan_halaman: TransaksiPenjualan1(),
            ),
            const Divider(),
            costum_item_menu(
              icon_menu: Icons.person_2_outlined,
              nama_menu_utama: "Shift",
              tujuan_halaman: ShiftPage(),
            ),
            const Divider(),
            costum_item_menu(
              icon_menu: Icons.book,
              nama_menu_utama: "Laporan",
              tujuan_halaman: ScreenLaporan(),
            ),
            const Divider()
          ],
        ),
      ),
    );
  }
}

class costum_item_menu extends StatelessWidget {
  costum_item_menu({
    super.key,
    required this.nama_menu_utama,
    required this.icon_menu,
    this.tujuan_halaman,
  });

  String nama_menu_utama;
  IconData icon_menu;
  Widget? tujuan_halaman;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => tujuan_halaman!),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(
              icon_menu,
              color: Colors.black,
              size: 24,
            ),
            const SizedBox(width: 15),
            Text(
              nama_menu_utama,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
