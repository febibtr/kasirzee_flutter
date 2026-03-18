import 'package:flutter/material.dart';
import 'package:kasir/daftar_login/masuk.dart';
import 'package:kasir/management/laporan/laporan_screen.dart';
import 'package:kasir/management/menu_utama.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MenuUtama(),
    );
  }
}
