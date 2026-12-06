import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profil_guru_screen.dart';
import 'monitoring_kelas_screen.dart';
import 'buat_tugas_screen.dart';

class DashboardGuruEmptyScreen extends StatelessWidget {
  const DashboardGuruEmptyScreen({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  void _bukaProfil(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfilGuruScreen()),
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
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 16.0,
                  ),
                  child: Column(
                    children: [
                      const HeaderGuruUniversalWidget(title: 'Dashboard Guru'),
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
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 18,
                  child: Center(
                    child: FloatingNavbarGuruWidget(
                      activeIndex: 0,
                      onTapHome: () {},
                      onTapAdd: () {
                        tampilkanDialogBuatTugasAtauAsesmen(context);
                      },
                      onTapPresentasi: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MonitoringKelasScreen(),
                          ),
                        );
                      },
                      onTapProfil: () => _bukaProfil(context),
                    ),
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

class DashboardGuruScreen extends DashboardGuruEmptyScreen {
  const DashboardGuruScreen({super.key});
}

class HeaderGuruUniversalWidget extends StatelessWidget {
  final String title;
  const HeaderGuruUniversalWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: DashboardGuruEmptyScreen.saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: DashboardGuruEmptyScreen.ebonyClay,
          width: 1.6,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              'assets/image/logoutama.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Image.asset(
                'assets/simukitlanding.png',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.build_circle_rounded,
                  color: DashboardGuruEmptyScreen.ebonyClay,
                  size: 34,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.baloo2(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: DashboardGuruEmptyScreen.ebonyClay,
              ),
            ),
          ),
          Image.asset(
            'assets/image/logoteks.png',
            height: 32,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _HeaderGuruStrokeText(
                  text: 'SimuKit',
                  fontSize: 16,
                  strokeWidth: 2.6,
                ),
                _HeaderGuruStrokeText(
                  text: 'Simulasi Merakit',
                  fontSize: 7.5,
                  strokeWidth: 1.8,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderGuruStrokeText extends StatelessWidget {
  final String text;
  final double fontSize;
  final double strokeWidth;

  const _HeaderGuruStrokeText({
    required this.text,
    required this.fontSize,
    required this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.baloo2(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      height: 1.05,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..strokeJoin = StrokeJoin.round
              ..color = DashboardGuruEmptyScreen.ebonyClay,
          ),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(color: DashboardGuruEmptyScreen.oldLace),
        ),
      ],
    );
  }
}

class FloatingNavbarGuruWidget extends StatelessWidget {
  final int activeIndex;
  final VoidCallback onTapHome;
  final VoidCallback onTapAdd;
  final VoidCallback onTapPresentasi;
  final VoidCallback onTapProfil;

  const FloatingNavbarGuruWidget({
    super.key,
    required this.activeIndex,
    required this.onTapHome,
    required this.onTapAdd,
    required this.onTapPresentasi,
    required this.onTapProfil,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: DashboardGuruEmptyScreen.saffronMango,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: DashboardGuruEmptyScreen.ebonyClay,
          width: 2.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _navItem(Icons.home_outlined, activeIndex == 0, onTapHome),
          const SizedBox(width: 18),
          _navItem(Icons.add_circle_outline_rounded, activeIndex == 1, onTapAdd),
          const SizedBox(width: 18),
          _navItem(
              Icons.present_to_all_rounded, activeIndex == 2, onTapPresentasi),
          const SizedBox(width: 18),
          _navItem(Icons.account_circle_outlined, activeIndex == 3, onTapProfil),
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
        color: isActive
            ? DashboardGuruEmptyScreen.ebonyClay
            : DashboardGuruEmptyScreen.tealBlue,
      ),
    );
  }
}