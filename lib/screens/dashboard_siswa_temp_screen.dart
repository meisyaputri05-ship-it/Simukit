import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profil_siswa_screen.dart';
import 'dashboard_siswa_fix_screen.dart';

class DashboardSiswaEmptyScreen extends StatelessWidget {
  const DashboardSiswaEmptyScreen({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  Future<void> _bukaProfil(BuildContext context) async {
    final bool? sudahJoin = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const ProfilSiswaScreen()),
    );

    if (sudahJoin == true && context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardSiswaFilledScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 16.0,
              ),
              child: Column(
                children: [
                  // Header Dashboard Siswa (Judul kiri, Ikon Profil kanan)
                  HeaderSiswaUniversalWidget(
                    title: 'Dashboard Siswa',
                    onTapProfil: () => _bukaProfil(context),
                  ),

                  // Konten Kosong di Tengah Layar
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'KELAS MASIH KOSONG,\nBUKA PROFIL UNTUK\nMENAMBAHKAN KELAS',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.baloo2(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: ebonyClay,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 36),
                            Container(
                              width: double.infinity,
                              height: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: const [
                                  BoxShadow(
                                    color: ebonyClay,
                                    offset: Offset(0, 3.5),
                                    blurRadius: 0,
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: () => _bukaProfil(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: saffronMango,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    side: const BorderSide(
                                      color: ebonyClay,
                                      width: 1.6,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Buka Profil',
                                  style: GoogleFonts.baloo2(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: ebonyClay,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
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

class DashboardSiswaScreen extends DashboardSiswaEmptyScreen {
  const DashboardSiswaScreen({super.key});
}

class HeaderSiswaUniversalWidget extends StatelessWidget {
  final String title;
  final VoidCallback? onTapProfil;

  const HeaderSiswaUniversalWidget({
    super.key,
    required this.title,
    this.onTapProfil,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
      decoration: BoxDecoration(
        color: DashboardSiswaEmptyScreen.saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: DashboardSiswaEmptyScreen.ebonyClay,
          width: 1.6,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.baloo2(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: DashboardSiswaEmptyScreen.ebonyClay,
            ),
          ),
          InkWell(
            onTap: onTapProfil ??
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfilSiswaScreen(),
                    ),
                  );
                },
            borderRadius: BorderRadius.circular(20),
            child: const Icon(
              Icons.account_circle_outlined,
              size: 34,
              color: DashboardSiswaEmptyScreen.tealBlue,
            ),
          ),
        ],
      ),
    );
  }
}

class FloatingNavbarSiswaWidget extends StatelessWidget {
  final int activeIndex;
  final VoidCallback onTapHome;
  final VoidCallback onTapProfil;

  const FloatingNavbarSiswaWidget({
    super.key,
    required this.activeIndex,
    required this.onTapHome,
    required this.onTapProfil,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
      decoration: BoxDecoration(
        color: DashboardSiswaEmptyScreen.saffronMango,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: DashboardSiswaEmptyScreen.ebonyClay,
          width: 1.6,
        ),
        boxShadow: const [
          BoxShadow(
            color: DashboardSiswaEmptyScreen.ebonyClay,
            offset: Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onTapHome,
            borderRadius: BorderRadius.circular(8),
            child: Icon(
              Icons.home_outlined,
              size: 30,
              color: activeIndex == 0
                  ? DashboardSiswaEmptyScreen.ebonyClay
                  : DashboardSiswaEmptyScreen.tealBlue,
            ),
          ),
          const SizedBox(width: 24),
          InkWell(
            onTap: onTapProfil,
            borderRadius: BorderRadius.circular(8),
            child: Icon(
              Icons.account_circle_outlined,
              size: 30,
              color: activeIndex == 1
                  ? DashboardSiswaEmptyScreen.ebonyClay
                  : DashboardSiswaEmptyScreen.tealBlue,
            ),
          ),
        ],
      ),
    );
  }
}