import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profil_siswa_screen.dart';
import 'simulasi_perakitan_screen.dart';
import 'asesmen_siswa_screen.dart';

class DashboardSiswaFilledScreen extends StatefulWidget {
  final String namaKelas;
  final String kodeKelas;

  const DashboardSiswaFilledScreen({
    super.key,
    this.namaKelas = 'Kelas XI TKJ 1',
    this.kodeKelas = 'TKJ2026',
  });

  @override
  State<DashboardSiswaFilledScreen> createState() =>
      _DashboardSiswaFilledScreenState();
}

class DashboardSiswaFixScreen extends DashboardSiswaFilledScreen {
  const DashboardSiswaFixScreen({
    super.key,
    super.namaKelas,
    super.kodeKelas,
  });
}

class _DashboardSiswaFilledScreenState
    extends State<DashboardSiswaFilledScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  Widget _buildHeaderSiswa() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ebonyClay, width: 1.6),
        boxShadow: const [
          BoxShadow(
            color: ebonyClay,
            offset: Offset(0, 2.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Dashboard Siswa',
            style: GoogleFonts.baloo2(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: ebonyClay,
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfilSiswaScreen(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(20),
            child: const Icon(
              Icons.account_circle,
              size: 36,
              color: tealBlue,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeaderSiswa(),
                  const SizedBox(height: 18),

                  // Kartu Info Kelas Siswa
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: almond,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: ebonyClay, width: 1.8),
                      boxShadow: const [
                        BoxShadow(
                          color: ebonyClay,
                          offset: Offset(0, 3.5),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.namaKelas,
                              style: GoogleFonts.baloo2(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Kode Kelas: ${widget.kodeKelas}',
                              style: GoogleFonts.baloo2(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: tealBlue,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: ebonyClay,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Aktif',
                            style: GoogleFonts.baloo2(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: orangeMango,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  Text(
                    'Daftar Materi & Simulasi',
                    style: GoogleFonts.baloo2(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // PERTEMUAN 1 (Tanpa tombol lingkaran Play)
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SimulasiPerakitanScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: ebonyClay,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ebonyClay, width: 1.8),
                        boxShadow: const [
                          BoxShadow(
                            color: ebonyClay,
                            offset: Offset(0, 3.5),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PERTEMUAN 1',
                            style: GoogleFonts.baloo2(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: orangeMango,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Simulasi Perakitan Komponen',
                            style: GoogleFonts.baloo2(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: almond,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: saffronMango,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Mulai Simulasi',
                              style: GoogleFonts.baloo2(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // PERTEMUAN 2 (Tanpa tombol lingkaran Play)
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AsesmenSiswaScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: saffronMango,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ebonyClay, width: 1.8),
                        boxShadow: const [
                          BoxShadow(
                            color: ebonyClay,
                            offset: Offset(0, 3.5),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PERTEMUAN 2',
                            style: GoogleFonts.baloo2(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: ebonyClay,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Asesmen Pemahaman Komponen PC',
                            style: GoogleFonts.baloo2(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: ebonyClay,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: ebonyClay,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Kerjakan Asesmen',
                              style: GoogleFonts.baloo2(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: orangeMango,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}