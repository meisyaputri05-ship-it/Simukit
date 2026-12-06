import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard_guru_fix_screen.dart';

class GuruBerhasilScreen extends StatelessWidget {
  final String namaKelas;
  final String kodeKelas;

  const GuruBerhasilScreen({
    super.key,
    required this.namaKelas,
    required this.kodeKelas,
  });

  static const Color ebonyClay = Color(0xFF252444);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color tealBlue = Color(0xFF145374);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: almond,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/image/patternbg.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const ColoredBox(color: almond),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/icon/Logo_Utama.svg',
                        width: 96,
                        height: 96,
                        placeholderBuilder: (_) => const Icon(
                          Icons.build_circle_rounded,
                          size: 90,
                          color: ebonyClay,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SvgPicture.asset(
                        'assets/icon/Logo_Teks.svg',
                        height: 44,
                        placeholderBuilder: (_) => Text(
                          'SimuKit',
                          style: GoogleFonts.baloo2(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: ebonyClay,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 28,
                        ),
                        decoration: BoxDecoration(
                          color: almond,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: ebonyClay, width: 2.0),
                          boxShadow: const [
                            BoxShadow(
                              color: ebonyClay,
                              offset: Offset(0, 4),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'KELAS BERHASIL\nDIBUAT !!',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.baloo2(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 14),
                            const Icon(
                              Icons.check_circle_outline_rounded,
                              size: 72,
                              color: tealBlue,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              namaKelas,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.baloo2(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: saffronMango,
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    Border.all(color: ebonyClay, width: 1.5),
                              ),
                              child: Text(
                                'Kode Kelas: $kodeKelas',
                                style: GoogleFonts.baloo2(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: ebonyClay,
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: saffronMango,
                                borderRadius: BorderRadius.circular(12),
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
                              child: InkWell(
                                onTap: () {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DashboardGuruFilledScreen(
                                        namaKelas: namaKelas,
                                        kodeKelas: kodeKelas,
                                      ),
                                    ),
                                    (_) => false,
                                  );
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 11),
                                  child: Text(
                                    'Masuk ke Dashboard',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.baloo2(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: ebonyClay,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}