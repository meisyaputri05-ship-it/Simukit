import 'package:flutter/material.dart';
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
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color tealBlue = Color(0xFF145374);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: almond,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    const Text(
                      'KELAS BERHASIL\nDIBUAT!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 80,
                      color: tealBlue,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      namaKelas,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: ebonyClay,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: saffronMango,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: ebonyClay, width: 1.4),
                      ),
                      child: Text(
                        'Kode Kelas: $kodeKelas',
                        style: const TextStyle(
                          fontFamily: 'Baloo',
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: ebonyClay,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: 215,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const DashboardGuruFilledScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ebonyClay,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Ke Dashboard Guru',
                          style: TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: orangeMango,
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
    );
  }
}