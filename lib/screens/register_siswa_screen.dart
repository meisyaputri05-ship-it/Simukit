import 'package:flutter/material.dart';

class RegisterSiswaScreen extends StatefulWidget {
  const RegisterSiswaScreen({super.key});

  @override
  State<RegisterSiswaScreen> createState() => _RegisterSiswaScreenState();
}

class _RegisterSiswaScreenState extends State<RegisterSiswaScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Palet Warna Resmi Figma SimuKit
  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color lightCarminePink = Color(0xFFD96D6D);
  static const Color arrowTeal = Color(0xFF145374);

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _prosesRegisterSiswa() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (username.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      _tampilkanPesan('Semua kolom wajib diisi!', isError: true);
      return;
    }

    if (password != confirmPassword) {
      _tampilkanPesan('Konfirmasi password tidak cocok!', isError: true);
      return;
    }

    _tampilkanPesan('Registrasi Siswa berhasil! Silakan login.', isError: false);
    Navigator.pop(context);
  }

  void _tampilkanPesan(String pesan, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          pesan,
          style: const TextStyle(
            fontFamily: 'Baloo',
            fontWeight: FontWeight.w700,
            color: oldLace,
          ),
        ),
        backgroundColor: isError ? lightCarminePink : ebonyClay,
      ),
    );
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
              // 1. Tombol Kembali (Panah biru teal di pojok kiri atas sesuai Figma)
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

              const SizedBox(height: 10),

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

              // 3. Logo Teks "SimuKit"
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

              // 4. Judul Halaman "Register Siswa"
              const Center(
                child: Text(
                  'Register Siswa',
                  style: TextStyle(
                    fontFamily: 'Baloo',
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: ebonyClay,
                  ),
                ),
              ),

              const SizedBox(height: 26),

              // 5. Input Username/Email
              _buildInputLabel('Username/Email'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _usernameController,
                isPassword: false,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              // 6. Input Password
              _buildInputLabel('Password'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _passwordController,
                isPassword: true,
              ),

              const SizedBox(height: 16),

              // 7. Input Konfirmasi Password
              _buildInputLabel('Konfirmasi Password'),
              const SizedBox(height: 6),
              _buildTextField(
                controller: _confirmPasswordController,
                isPassword: true,
              ),

              const SizedBox(height: 28),

              // 8. Tombol Register Kuning (Sesuai Figma)
              _TombolRegisterSiswaNeo(
                onTap: _prosesRegisterSiswa,
                backgroundColor: saffronMango,
                pressedColor: orangeMango,
              ),

              const SizedBox(height: 16),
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

class _TombolRegisterSiswaNeo extends StatefulWidget {
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color pressedColor;

  const _TombolRegisterSiswaNeo({
    required this.onTap,
    required this.backgroundColor,
    required this.pressedColor,
  });

  @override
  State<_TombolRegisterSiswaNeo> createState() =>
      _TombolRegisterSiswaNeoState();
}

class _TombolRegisterSiswaNeoState extends State<_TombolRegisterSiswaNeo> {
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
            color: _RegisterSiswaScreenState.ebonyClay,
            width: 1.5,
          ),
          boxShadow: _isPressed
              ? []
              : const [
                  BoxShadow(
                    color: _RegisterSiswaScreenState.ebonyClay,
                    offset: Offset(0, 3),
                    blurRadius: 0,
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: const Text(
          'Register',
          style: TextStyle(
            fontFamily: 'Baloo',
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _RegisterSiswaScreenState.ebonyClay,
          ),
        ),
      ),
    );
  }
}