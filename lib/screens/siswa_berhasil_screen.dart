import 'package:flutter/material.dart';
import 'dashboard_siswa_temp_screen.dart';

class SiswaBerhasilScreen extends StatelessWidget {
  const SiswaBerhasilScreen({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color almond = Color(0xFFEFDDC8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: almond,
          image: DecorationImage(
            image: AssetImage('assets/image/patternbg.png'),
            repeat: ImageRepeat.repeat,
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(flex: 2),

                // 1. Logo Utama
                Center(
                  child: Container(
                    width: 165,
                    height: 165,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/image/logoutama.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // 2. Logo Teks "SimuKit - Simulasi Merakit"
                Center(
                  child: Image.asset(
                    'assets/image/logoteks.png',
                    width: 230,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 16),

                // 3. Status "LOGIN BERHASIL !!"
                const Center(
                  child: Text(
                    'LOGIN BERHASIL !!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // 4. Tombol "Lanjutkan ke Dashboard"
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardSiswaScreen(),
                        ),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Lanjutkan ke Dashboard',
                      style: TextStyle(
                        fontFamily: 'Baloo',
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: orangeMango,
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}