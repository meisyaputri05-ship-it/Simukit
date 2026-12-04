import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'profil_siswa_screen.dart';

class DashboardSiswaScreen extends StatelessWidget {
  const DashboardSiswaScreen({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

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
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'KELAS MASIH KOSONG,\nBUKA PROFIL UNTUK\nMENAMBAHKAN KELAS',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 28),
                      _TombolBukaProfilSiswaNeo(
                        onTap: () => _bukaProfil(context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- HEADER UNIVERSAL DASHBOARD SISWA (SESUAI FIGMA) ---
class HeaderDashboardSiswaUniversalWidget extends StatelessWidget {
  final VoidCallback onTapProfil;

  const HeaderDashboardSiswaUniversalWidget({
    super.key,
    required this.onTapProfil,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: DashboardSiswaScreen.saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: DashboardSiswaScreen.ebonyClay,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Dashboard Siswa',
            style: TextStyle(
              fontFamily: 'Baloo',
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: DashboardSiswaScreen.ebonyClay,
            ),
          ),
          InkWell(
            onTap: onTapProfil,
            borderRadius: BorderRadius.circular(20),
            child: SvgPicture.asset(
              'assets/icon/profil.svg',
              width: 34,
              height: 34,
              colorFilter: const ColorFilter.mode(
                DashboardSiswaScreen.tealBlue,
                BlendMode.srcIn,
              ),
              placeholderBuilder: (_) => const Icon(
                Icons.account_circle_outlined,
                color: DashboardSiswaScreen.tealBlue,
                size: 34,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TombolBukaProfilSiswaNeo extends StatefulWidget {
  final VoidCallback onTap;
  const _TombolBukaProfilSiswaNeo({required this.onTap});

  @override
  State<_TombolBukaProfilSiswaNeo> createState() =>
      _TombolBukaProfilSiswaNeoState();
}

class _TombolBukaProfilSiswaNeoState extends State<_TombolBukaProfilSiswaNeo> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 90),
        width: 245,
        height: 48,
        transform: Matrix4.translationValues(
          _isPressed ? 1.0 : 0.0,
          _isPressed ? 2.5 : 0.0,
          0.0,
        ),
        decoration: BoxDecoration(
          color: _isPressed
              ? DashboardSiswaScreen.orangeMango
              : DashboardSiswaScreen.saffronMango,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: DashboardSiswaScreen.ebonyClay,
            width: 1.6,
          ),
          boxShadow: _isPressed
              ? []
              : const [
                  BoxShadow(
                    color: DashboardSiswaScreen.ebonyClay,
                    offset: Offset(0, 3),
                    blurRadius: 0,
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: const Text(
          'Buka Profil',
          style: TextStyle(
            fontFamily: 'Baloo',
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: DashboardSiswaScreen.ebonyClay,
          ),
        ),
      ),
    );
  }
}