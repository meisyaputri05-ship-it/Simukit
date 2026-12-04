import 'package:flutter/material.dart';
import 'dashboard_siswa_temp_screen.dart';
import 'profil_siswa_screen.dart';
import 'simulasi_perakitan_screen.dart';

class DashboardSiswaFilledScreen extends StatelessWidget {
  const DashboardSiswaFilledScreen({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);

  void _bukaProfil(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilSiswaScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            children: [
              HeaderDashboardSiswaUniversalWidget(
                onTapProfil: () => _bukaProfil(context),
              ),
              const SizedBox(height: 20),
              const Expanded(
                child: ListPertemuanSiswaWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- WIDGET LIST PERTEMUAN ---
class ListPertemuanSiswaWidget extends StatelessWidget {
  const ListPertemuanSiswaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        // PERTEMUAN 1: Diklik menuju Simulasi Perakitan
        CardPertemuanSiswaWidget(
          judulPertemuan: 'PERTEMUAN 1',
          subJudul: 'Pemasangan CPU dan RAM',
          deskripsi:
              'Pemasangan CPU Intel i5-13600K dan RAM DDR4 3200 Mhz Pada Motherboard ATX Z790',
          imageAssetPath: 'assets/image/pertemuan1.png',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SimulasiPerakitanScreen(),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        // PERTEMUAN 2
        CardPertemuanSiswaWidget(
          judulPertemuan: 'PERTEMUAN 2',
          subJudul: 'Pemasangan CPU dan RAM',
          deskripsi:
              'Pemasangan VGA RTX 4060 Untuk PC Dengan Konfigurasi CPU Intel i5-13600K dan RAM DDR4 3200 Mhz Pada Motherboard ATX Z790',
          imageAssetPath: 'assets/image/pertemuan2.png',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Pertemuan 2 akan segera dibuka setelah Pertemuan 1 selesai!',
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontWeight: FontWeight.w700,
                    color: DashboardSiswaFilledScreen.oldLace,
                  ),
                ),
                backgroundColor: DashboardSiswaFilledScreen.ebonyClay,
              ),
            );
          },
        ),
      ],
    );
  }
}

// --- WIDGET CARD PERTEMUAN (ITEM) ---
class CardPertemuanSiswaWidget extends StatelessWidget {
  final String judulPertemuan;
  final String subJudul;
  final String deskripsi;
  final String imageAssetPath;
  final VoidCallback? onTap;

  const CardPertemuanSiswaWidget({
    super.key,
    required this.judulPertemuan,
    required this.subJudul,
    required this.deskripsi,
    required this.imageAssetPath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: DashboardSiswaFilledScreen.ebonyClay,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Container Gambar Komponen Perakitan
              Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: DashboardSiswaFilledScreen.almond,
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  imageAssetPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.developer_board_rounded,
                      size: 52,
                      color: DashboardSiswaFilledScreen.ebonyClay,
                    );
                  },
                ),
              ),
              const SizedBox(width: 14),
              // Teks Informasi Pertemuan
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      judulPertemuan,
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: DashboardSiswaFilledScreen.orangeMango,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subJudul,
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: DashboardSiswaFilledScreen.orangeMango,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      deskripsi,
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: DashboardSiswaFilledScreen.orangeMango,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}