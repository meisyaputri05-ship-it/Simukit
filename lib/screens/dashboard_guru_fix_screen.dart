import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profil_guru_screen.dart';
import 'monitoring_kelas_screen.dart';
import 'buat_tugas_screen.dart';

class DashboardGuruFilledScreen extends StatefulWidget {
  final String namaKelas;
  final String kodeKelas;

  const DashboardGuruFilledScreen({
    super.key,
    this.namaKelas = 'Kelas XI TKJ 1',
    this.kodeKelas = 'TKJ2026',
  });

  @override
  State<DashboardGuruFilledScreen> createState() =>
      _DashboardGuruFilledScreenState();
}

class DashboardGuruFixScreen extends DashboardGuruFilledScreen {
  const DashboardGuruFixScreen({
    super.key,
    super.namaKelas,
    super.kodeKelas,
  });
}

class _DashboardGuruFilledScreenState extends State<DashboardGuruFilledScreen> {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  final List<dynamic> _daftarPertemuan = [
    {
      'judul': 'PERTEMUAN 1',
      'subJudul': 'Simulasi Perakitan Motherboard & CPU',
    },
    {
      'judul': 'PERTEMUAN 2',
      'subJudul': 'Asesmen Pemahaman Komponen PC',
    },
  ];

  Widget _buildHeaderGuru() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ebonyClay, width: 1.6),
        boxShadow: const [
          BoxShadow(
            color: ebonyClay,
            offset: Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            'assets/icon/Logo_Utama.svg',
            width: 38,
            height: 38,
            placeholderBuilder: (_) => const Icon(
              Icons.build_circle_rounded,
              color: ebonyClay,
              size: 34,
            ),
          ),
          Expanded(
            child: Text(
              'Dashboard Guru',
              textAlign: TextAlign.center,
              style: GoogleFonts.baloo2(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: ebonyClay,
              ),
            ),
          ),
          SvgPicture.asset(
            'assets/icon/Logo_Teks.svg',
            height: 32,
            fit: BoxFit.contain,
            placeholderBuilder: (_) => Text(
              'SimuKit',
              style: GoogleFonts.baloo2(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: ebonyClay,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingNavbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: saffronMango,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ebonyClay, width: 1.6),
        boxShadow: const [
          BoxShadow(
            color: ebonyClay,
            offset: Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _navItem(Icons.home_outlined, true, () {}),
          const SizedBox(width: 18),
          _navItem(Icons.add_circle_outline_rounded, false, () {
            tampilkanDialogBuatTugasAtauAsesmen(
              context,
              onTugasDisimpan: (judul, subJudul) {
                setState(() {
                  _daftarPertemuan.add({
                    'judul': judul,
                    'subJudul': subJudul,
                  });
                });
              },
            );
          }),
          const SizedBox(width: 18),
          _navItem(Icons.present_to_all_rounded, false, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const MonitoringKelasScreen(),
              ),
            );
          }),
          const SizedBox(width: 18),
          _navItem(Icons.account_circle_outlined, false, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProfilGuruScreen(),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, bool isActive, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Icon(
        icon,
        size: 30,
        color: isActive ? ebonyClay : tealBlue,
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
            child: Stack(
              children: [
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeaderGuru(),
                      const SizedBox(height: 18),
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
                        'Daftar Tugas & Asesmen',
                        style: GoogleFonts.baloo2(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(_daftarPertemuan.length, (i) {
                        final item = _daftarPertemuan[i] as Map<String, String>;
                        final bool isDark = i % 2 == 0;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const MonitoringKelasScreen(),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isDark ? ebonyClay : saffronMango,
                                borderRadius: BorderRadius.circular(14),
                                border:
                                    Border.all(color: ebonyClay, width: 1.8),
                                boxShadow: const [
                                  BoxShadow(
                                    color: ebonyClay,
                                    offset: Offset(0, 3.5),
                                    blurRadius: 0,
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item['judul'] ?? '',
                                          style: GoogleFonts.baloo2(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w800,
                                            color: isDark
                                                ? orangeMango
                                                : ebonyClay,
                                            height: 1.1,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item['subJudul'] ?? '',
                                          style: GoogleFonts.baloo2(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: isDark ? almond : ebonyClay,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: isDark ? orangeMango : tealBlue,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 18,
                  child: Center(
                    child: _buildFloatingNavbar(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}