import 'package:flutter/material.dart';
import 'register_siswa_screen.dart';
import 'siswa_berhasil_screen.dart';
import 'siswa_gagal_screen.dart';

class LoginSiswaScreen extends StatefulWidget {
  const LoginSiswaScreen({super.key});

  @override
  State<LoginSiswaScreen> createState() => _LoginSiswaScreenState();
}

class _LoginSiswaScreenState extends State<LoginSiswaScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Palet Warna Resmi Figma SimuKit
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color arrowTeal = Color(0xFF145374);

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _prosesLoginSiswa() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    // Simulasi validasi (Berhasil jika username diisi & password == '123')
    if (username.isNotEmpty && password == '123') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SiswaBerhasilScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SiswaGagalScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oldLace,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Tombol Kembali (Panah biru teal di kiri atas)
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: arrowTeal,
                    size: 36,
                  ),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),

              const SizedBox(height: 12),

              // 2. Logo Kotak Utama
              Center(
                child: Container(
                  width: 155,
                  height: 155,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/image/logoutama.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // 3. Logo Teks "SimuKit" (sesuai frame Login Siswa)
              Center(
                child: Image.asset(
                  'assets/image/SimuKit-1.png',
                  height: 46,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'assets/image/logoteks.png',
                      height: 46,
                      fit: BoxFit.contain,
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // 4. Judul Halaman "Login Siswa"
              const Center(
                child: Text(
                  'Login Siswa',
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 5. Input Username/Email
              _buildInputLabel('Username/Email'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _usernameController,
                isPassword: false,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 18),

              // 6. Input Password
              _buildInputLabel('Password'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _passwordController,
                isPassword: true,
              ),

              const SizedBox(height: 28),

              // 7. Tombol Login Kuning dengan Hard Shadow
              _TombolLoginSiswaNeo(
                onTap: _prosesLoginSiswa,
                backgroundColor: saffronMango,
                pressedColor: orangeMango,
              ),

              const SizedBox(height: 16),

              // 8. Teks "Atau"
              const Center(
                child: Text(
                  'Atau',
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 9. Link Register Siswa
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterSiswaScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Klik Disini Untuk Register',
                    style: TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                      decoration: TextDecoration.underline,
                      decorationColor: ebonyClay,
                      decorationThickness: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'Baloo',
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: ebonyClay,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required bool isPassword,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: oldLace,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ebonyClay, width: 1.5),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontFamily: 'Baloo',
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: ebonyClay,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
      ),
    );
  }
}

class _TombolLoginSiswaNeo extends StatefulWidget {
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color pressedColor;

  const _TombolLoginSiswaNeo({
    required this.onTap,
    required this.backgroundColor,
    required this.pressedColor,
  });

  @override
  State<_TombolLoginSiswaNeo> createState() => _TombolLoginSiswaNeoState();
}

class _TombolLoginSiswaNeoState extends State<_TombolLoginSiswaNeo> {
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
        height: 50,
        transform: Matrix4.translationValues(
          _isPressed ? 1.0 : 0.0,
          _isPressed ? 2.5 : 0.0,
          0.0,
        ),
        decoration: BoxDecoration(
          color: _isPressed ? widget.pressedColor : widget.backgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _LoginSiswaScreenState.ebonyClay,
            width: 1.5,
          ),
          boxShadow: _isPressed
              ? []
              : const [
                  BoxShadow(
                    color: _LoginSiswaScreenState.ebonyClay,
                    offset: Offset(0, 3),
                    blurRadius: 0,
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: const Text(
          'Login',
          style: TextStyle(
            fontFamily: 'Baloo',
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _LoginSiswaScreenState.ebonyClay,
          ),
        ),
      ),
    );
  }
}