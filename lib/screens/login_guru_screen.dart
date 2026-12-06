import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dashboard_guru_temp_screen.dart';
import 'register_guru_screen.dart';

class LoginGuruPalette {
  static const Color ebonyClay = Color(0xFF252444);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
}

class LoginGuruScreen extends StatefulWidget {
  const LoginGuruScreen({
    super.key,
    this.onRegisterTap,
    this.onLoginSubmit,
  });

  final VoidCallback? onRegisterTap;
  final Future<bool> Function(String username, String password)? onLoginSubmit;

  @override
  State<LoginGuruScreen> createState() => _LoginGuruScreenState();
}

class _LoginGuruScreenState extends State<LoginGuruScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_isSubmitting) return;

    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    setState(() => _isSubmitting = true);

    bool isSuccess;
    if (widget.onLoginSubmit != null) {
      isSuccess = await widget.onLoginSubmit!(username, password);
    } else {
      isSuccess = username.isNotEmpty && password.isNotEmpty;
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (isSuccess) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginBerhasilScreen(
            tujuanDashboard: DashboardGuruEmptyScreen(),
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LoginGagalScreen(
            onRetry: () => Navigator.pop(context),
          ),
        ),
      );
    }
  }

  InputDecoration _fieldDecoration({Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: LoginGuruPalette.oldLace,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: LoginGuruPalette.ebonyClay,
          width: 1.6,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: LoginGuruPalette.ebonyClay,
          width: 2.2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LoginGuruPalette.oldLace,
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
                          color: LoginGuruPalette.ebonyClay,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const _SimuKitBrandHeader(
                    logoSize: 155,
                    logoTeksHeight: 46,
                    subtitle: 'Simulasi Merakit',
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Login Guru',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.baloo2(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: LoginGuruPalette.ebonyClay,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Username/Email',
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: LoginGuruPalette.ebonyClay,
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
                      color: LoginGuruPalette.ebonyClay,
                    ),
                    decoration: _fieldDecoration(),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Password',
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: LoginGuruPalette.ebonyClay,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _handleLogin(),
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: LoginGuruPalette.ebonyClay,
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
                          color: LoginGuruPalette.ebonyClay,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _BrutalActionButton(
                    label: _isSubmitting ? 'Memproses...' : 'Login',
                    onTap: _isSubmitting ? null : _handleLogin,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Atau',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.baloo2(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: LoginGuruPalette.ebonyClay,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: InkWell(
                      onTap: widget.onRegisterTap ??
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RegisterGuruScreen(),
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
                            color: LoginGuruPalette.ebonyClay,
                            decoration: TextDecoration.underline,
                            decorationColor: LoginGuruPalette.ebonyClay,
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

class LoginBerhasilScreen extends StatelessWidget {
  const LoginBerhasilScreen({
    super.key,
    this.tujuanDashboard,
  });

  final Widget? tujuanDashboard;

  @override
  Widget build(BuildContext context) {
    return _LoginStatusScaffold(
      title: 'LOGIN BERHASIL !!',
      isSuccess: true,
      buttonLabel: 'Lanjutkan ke Dashboard',
      onButtonTap: () {
        final target = tujuanDashboard ?? const DashboardGuruEmptyScreen();
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => target),
          (_) => false,
        );
      },
    );
  }
}

class LoginGagalScreen extends StatelessWidget {
  const LoginGagalScreen({
    super.key,
    this.onRetry,
  });

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return _LoginStatusScaffold(
      title: 'LOGIN GAGAL !!',
      isSuccess: false,
      buttonLabel: 'Login Ulang',
      onButtonTap: onRetry ?? () => Navigator.pop(context),
    );
  }
}

class _LoginStatusScaffold extends StatelessWidget {
  const _LoginStatusScaffold({
    required this.title,
    required this.isSuccess,
    required this.buttonLabel,
    required this.onButtonTap,
  });

  final String title;
  final bool isSuccess;
  final String buttonLabel;
  final VoidCallback onButtonTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LoginGuruPalette.almond,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/image/patternbg.png',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: LoginGuruPalette.almond),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 24,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const _SimuKitBrandHeader(
                        logoSize: 112,
                        logoTeksHeight: 40,
                        subtitle: 'Simulasi Merakit',
                      ),
                      const SizedBox(height: 22),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 28,
                        ),
                        decoration: BoxDecoration(
                          color: LoginGuruPalette.almond,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: LoginGuruPalette.ebonyClay,
                            width: 2.0,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: LoginGuruPalette.ebonyClay,
                              offset: Offset(0, 4),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.baloo2(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: LoginGuruPalette.ebonyClay,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: LoginGuruPalette.ebonyClay,
                                  width: 2.4,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                isSuccess
                                    ? Icons.check_rounded
                                    : Icons.close_rounded,
                                size: 36,
                                color: LoginGuruPalette.ebonyClay,
                              ),
                            ),
                            const SizedBox(height: 22),
                            _BrutalActionButton(
                              label: buttonLabel,
                              onTap: onButtonTap,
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

class _SimuKitBrandHeader extends StatelessWidget {
  const _SimuKitBrandHeader({
    required this.logoSize,
    required this.logoTeksHeight,
    this.subtitle,
  });

  final double logoSize;
  final double logoTeksHeight;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: logoSize,
          height: logoSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/image/logoutama.png',
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 14),
        Image.asset(
          'assets/image/logoteks.png',
          height: logoTeksHeight,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => Column(
            children: [
              const _BalooStrokeText(
                text: 'SimuKit',
                fontSize: 36,
                fillColor: LoginGuruPalette.almond,
                strokeColor: LoginGuruPalette.ebonyClay,
                strokeWidth: 4.2,
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                _BalooStrokeText(
                  text: subtitle!,
                  fontSize: 15,
                  fillColor: LoginGuruPalette.almond,
                  strokeColor: LoginGuruPalette.ebonyClay,
                  strokeWidth: 3.0,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _BrutalActionButton extends StatelessWidget {
  const _BrutalActionButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: LoginGuruPalette.saffronMango,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: LoginGuruPalette.ebonyClay,
          width: 1.8,
        ),
        boxShadow: const [
          BoxShadow(
            color: LoginGuruPalette.ebonyClay,
            offset: Offset(0, 3.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.baloo2(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: LoginGuruPalette.ebonyClay,
                height: 1.15,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BalooStrokeText extends StatelessWidget {
  const _BalooStrokeText({
    required this.text,
    required this.fontSize,
    required this.fillColor,
    required this.strokeColor,
    required this.strokeWidth,
  });

  final String text;
  final double fontSize;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;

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
              ..color = strokeColor,
          ),
        ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: style.copyWith(color: fillColor),
        ),
      ],
    );
  }
}