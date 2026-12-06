import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
  bool _obscurePassword = true;

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color oldLace = Color(0xFFFEF4EA);

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _prosesLoginSiswa() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isNotEmpty && password.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SiswaBerhasilScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SiswaGagalScreen()),
      );
    }
  }

  InputDecoration _fieldDecoration({Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: oldLace,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ebonyClay, width: 1.6),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ebonyClay, width: 2.2),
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
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(12),
                      child: const Padding(
                        padding: EdgeInsets.all(6),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: ebonyClay,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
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
                  Center(
                    child: Image.asset(
                      'assets/image/logoteks.png',
                      height: 46,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Login Siswa',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.baloo2(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: ebonyClay,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Username/Email',
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ebonyClay,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _usernameController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ebonyClay,
                    ),
                    decoration: _fieldDecoration(),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Password',
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ebonyClay,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _prosesLoginSiswa(),
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ebonyClay,
                    ),
                    decoration: _fieldDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: ebonyClay,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _NeoButton(
                    label: 'Login',
                    onTap: _prosesLoginSiswa,
                    backgroundColor: saffronMango,
                    pressedColor: orangeMango,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Atau',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ebonyClay,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RegisterSiswaScreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Text(
                          'Klik Disini Untuk Register',
                          style: GoogleFonts.baloo2(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: ebonyClay,
                            decoration: TextDecoration.underline,
                            decorationColor: ebonyClay,
                            decorationThickness: 1.5,
                          ),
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

class _NeoButton extends StatefulWidget {
  const _NeoButton({
    required this.label,
    required this.onTap,
    required this.backgroundColor,
    required this.pressedColor,
  });

  final String label;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color pressedColor;

  @override
  State<_NeoButton> createState() => _NeoButtonState();
}

class _NeoButtonState extends State<_NeoButton> {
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
        height: 48,
        transform: Matrix4.translationValues(
          _isPressed ? 1.0 : 0.0,
          _isPressed ? 2.5 : 0.0,
          0.0,
        ),
        decoration: BoxDecoration(
          color: _isPressed ? widget.pressedColor : widget.backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _LoginSiswaScreenState.ebonyClay,
            width: 1.8,
          ),
          boxShadow: _isPressed
              ? []
              : const [
                  BoxShadow(
                    color: _LoginSiswaScreenState.ebonyClay,
                    offset: Offset(0, 3.5),
                    blurRadius: 0,
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: Text(
          widget.label,
          style: GoogleFonts.baloo2(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: _LoginSiswaScreenState.ebonyClay,
          ),
        ),
      ),
    );
  }
}