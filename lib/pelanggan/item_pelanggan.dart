import 'package:flutter/material.dart';
import 'package:kasir/model/pelanggan_model.dart';

class ItemPelanggan extends StatelessWidget {
  final Pelanggan item;

  const ItemPelanggan({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            item.nama_pelanggan?.substring(0, 2).toUpperCase() ?? '--',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
      title: Text(
        item.nama_pelanggan ?? 'Nama tidak tersedia',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(item.email ?? 'Email tidak tersedia'),
    );
  }
}
