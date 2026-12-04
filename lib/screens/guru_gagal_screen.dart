import 'package:flutter/material.dart';

class LoginGuruGagalScreen extends StatelessWidget {
  const LoginGuruGagalScreen({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color lightCarminePink = Color(0xFFD96D6D);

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

                const SizedBox(height: 18),

                // 3. Ikon Silang Besar "X" (Light Carmine Pink #D96D6D)
                const Center(
                  child: Icon(
                    Icons.close_rounded,
                    size: 68,
                    color: lightCarminePink,
                    weight: 900,
                  ),
                ),

                const SizedBox(height: 4),

                // 4. Teks Status "LOGIN GAGAL !!"
                const Center(
                  child: Text(
                    'LOGIN GAGAL !!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: lightCarminePink,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // 5. Tombol "Login Ulang"
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      // Kembali ke halaman Login Guru
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ebonyClay,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Login Ulang',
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