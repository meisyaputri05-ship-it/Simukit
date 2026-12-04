import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_siswa_screen.dart';
import 'login_guru_screen.dart';

class SimuKitApp extends StatelessWidget {
  const SimuKitApp({super.key});

  static const Color ebonyClay = Color(0xFF252444);
  static const Color orangeMango = Color(0xFFF7D15F);
  static const Color saffronMango = Color(0xFFEBC558);
  static const Color almond = Color(0xFFEFDDC8);
  static const Color oldLace = Color(0xFFFEF4EA);
  static const Color lightCarminePink = Color(0xFFD96D6D);
  static const Color iconTeal = Color(0xFF145374);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SimuKit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: oldLace,
        textTheme: GoogleFonts.baloo2TextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: orangeMango,
          primary: ebonyClay,
          secondary: saffronMango,
        ),
      ),
      home: const LandingScreen(),
    );
  }
}

class LandingScreen extends StatelessWidget {
  const LandingScreen({
    super.key,
    this.onSelectSiswa,
    this.onSelectGuru,
  });

  final VoidCallback? onSelectSiswa;
  final VoidCallback? onSelectGuru;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEBE09E), // Kuning pastel sesuai Figma
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Background Pattern (diperbaiki path-nya ke assets/image/)
          Positioned.fill(
            child: Image.asset(
              'assets/image/patternbg.png',
              fit: BoxFit.cover,
              repeat: ImageRepeat.repeat,
              errorBuilder: (_, _, _) => Image.asset(
                'assets/patternbg.png',
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    const ColoredBox(color: Color(0xFFEBE09E)),
              ),
            ),
          ),

          // 2. Konten Utama
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 36),

                      // Logo Utama (disamakan dengan login_siswa_screen.dart)
                      Container(
                        width: 152,
                        height: 152,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          'assets/image/logoutama.png',
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Image.asset(
                            'assets/simukitlanding.png',
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => const Icon(
                              Icons.build_circle_rounded,
                              size: 96,
                              color: SimuKitApp.ebonyClay,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Judul "SimuKit"
                      const _BalooStrokeText(
                        text: 'SimuKit',
                        fontSize: 40,
                        fillColor: SimuKitApp.oldLace,
                        strokeColor: SimuKitApp.ebonyClay,
                        strokeWidth: 4.5,
                      ),

                      // Subjudul "Simulasi Merakit"
                      const _BalooStrokeText(
                        text: 'Simulasi Merakit',
                        fontSize: 15,
                        fillColor: SimuKitApp.oldLace,
                        strokeColor: SimuKitApp.ebonyClay,
                        strokeWidth: 3.0,
                      ),

                      const SizedBox(height: 44),

                      // Teks "Login Sebagai ?"
                      Text(
                        'Login Sebagai ?',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.baloo2(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: SimuKitApp.ebonyClay,
                          height: 1.15,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Kartu Pilihan Siswa & Guru (pakai SVG dari pubspec.yaml)
                      Row(
                        children: [
                          Expanded(
                            child: _RoleButtonBox(
                              label: 'Siswa',
                              svgPath: 'assets/icon/siswa.svg',
                              fallbackIcon: Icons.backpack_outlined,
                              onTap: onSelectSiswa ??
                                  () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const LoginSiswaScreen(),
                                      ),
                                    );
                                  },
                            ),
                          ),
                          const SizedBox(width: 22),
                          Expanded(
                            child: _RoleButtonBox(
                              label: 'Guru',
                              svgPath: 'assets/icon/guru.svg',
                              fallbackIcon: Icons.co_present_outlined,
                              onTap: onSelectGuru ??
                                  () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const LoginGuruScreen(),
                                      ),
                                    );
                                  },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 36),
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

class _RoleButtonBox extends StatefulWidget {
  const _RoleButtonBox({
    required this.label,
    required this.svgPath,
    required this.fallbackIcon,
    required this.onTap,
  });

  final String label;
  final String svgPath;
  final IconData fallbackIcon;
  final VoidCallback onTap;

  @override
  State<_RoleButtonBox> createState() => _RoleButtonBoxState();
}

class _RoleButtonBoxState extends State<_RoleButtonBox> {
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
        transform: Matrix4.translationValues(
          _isPressed ? 1.0 : 0.0,
          _isPressed ? 2.5 : 0.0,
          0.0,
        ),
        decoration: BoxDecoration(
          color: _isPressed
              ? SimuKitApp.saffronMango
              : SimuKitApp.orangeMango,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: SimuKitApp.ebonyClay,
            width: 2.0,
          ),
          boxShadow: _isPressed
              ? []
              : const [
                  BoxShadow(
                    color: SimuKitApp.ebonyClay,
                    offset: Offset(0, 3.5),
                    blurRadius: 0,
                  ),
                ],
        ),
        child: AspectRatio(
          aspectRatio: 0.96,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 18, 12, 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Center(
                    child: SvgPicture.asset(
                      widget.svgPath,
                      width: 56,
                      height: 56,
                      colorFilter: const ColorFilter.mode(
                        SimuKitApp.iconTeal,
                        BlendMode.srcIn,
                      ),
                      placeholderBuilder: (_) => Icon(
                        widget.fallbackIcon,
                        size: 54,
                        color: SimuKitApp.iconTeal,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.baloo2(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: SimuKitApp.ebonyClay,
                    height: 1.05,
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
      height: 1.08,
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