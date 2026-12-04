// lib/widgets/komponen_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class KomponenCard extends StatelessWidget {
  final String nama;
  final String ikon;

  const KomponenCard({super.key, required this.nama, required this.ikon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: SvgPicture.asset(ikon, width: 40, height: 40),
        title: Text(nama, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Navigasi akan ditambahkan di sini nanti
        },
      ),
    );
  }
}