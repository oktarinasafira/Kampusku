import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';

class KartuMataKuliah extends StatelessWidget {
  const KartuMataKuliah({super.key, required this.mk, this.onTap});

  final MataKuliah mk;
  final VoidCallback? onTap;

  static const Color navy = Color(0xFF071629);
  static const Color navyLight = Color(0xFF0A2345);
  static const Color blueIcon = Color(0xFF10427D);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: navy,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: const BorderSide(color: navyLight, width: 1),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: blueIcon,
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.menu_book_rounded,
            color: Colors.white,
            size: 23,
          ),
        ),
        title: Text(
          mk.nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: Colors.white,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            mk.kode,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.white),
      ),
    );
  }
}
